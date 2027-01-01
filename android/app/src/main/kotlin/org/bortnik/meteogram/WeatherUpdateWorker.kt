package org.bortnik.meteogram

import android.content.Context
import android.os.Build
import android.util.Log
import androidx.work.Constraints
import androidx.work.ExistingPeriodicWorkPolicy
import androidx.work.ExistingWorkPolicy
import androidx.work.NetworkType
import androidx.work.OneTimeWorkRequestBuilder
import androidx.work.PeriodicWorkRequestBuilder
import androidx.work.WorkManager
import androidx.work.Worker
import androidx.work.WorkerParameters
import java.util.concurrent.TimeUnit

/**
 * WorkManager Worker for periodic weather updates.
 * More battery-efficient than AlarmManager as work is batched by the OS.
 *
 * Runs approximately every 30 minutes when network is available.
 * Fetches weather if data is stale (>15 min old), otherwise just re-renders chart.
 */
class WeatherUpdateWorker(
    context: Context,
    params: WorkerParameters
) : Worker(context, params) {

    companion object {
        private const val TAG = "WeatherUpdateWorker"
        private const val WORK_NAME = "periodic_weather_update"
        private const val RETRY_WORK_NAME = "place_change_retry"
        private const val MAX_RETRIES = 5

        private val constraints = Constraints.Builder()
            .setRequiredNetworkType(NetworkType.CONNECTED)
            .build()

        /**
         * Enqueue periodic weather update work.
         * Uses KEEP policy to avoid re-enqueuing if already scheduled.
         */
        fun enqueue(context: Context) {
            // 30 minute interval - WorkManager will batch with other work for battery efficiency
            val workRequest = PeriodicWorkRequestBuilder<WeatherUpdateWorker>(
                30, TimeUnit.MINUTES
            )
                .setConstraints(constraints)
                .build()

            WorkManager.getInstance(context).enqueueUniquePeriodicWork(
                WORK_NAME,
                ExistingPeriodicWorkPolicy.KEEP,
                workRequest
            )
            Log.d(TAG, "Periodic weather update work enqueued (30 min interval)")
        }

        /** Update once more as soon as there is a connection, for a newly chosen place. */
        fun enqueueRetry(context: Context) {
            WorkManager.getInstance(context).enqueueUniqueWork(
                RETRY_WORK_NAME,
                ExistingWorkPolicy.REPLACE,
                OneTimeWorkRequestBuilder<WeatherUpdateWorker>().setConstraints(constraints).build()
            )
        }
    }

    override fun doWork(): Result {
        Log.d(TAG, "Periodic weather update running")

        try {
            // Check for Material You color changes (Android 12+)
            if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.S) {
                if (MaterialYouColorExtractor.updateColorsIfChanged(applicationContext)) {
                    Log.d(TAG, "Material You colors changed - will re-render with new colors")
                }
            }

            // Fetch weather if stale, otherwise just re-render
            if (WidgetUtils.isWeatherDataStale(applicationContext)) {
                Log.d(TAG, "Weather data stale - fetching fresh data")
                WidgetUtils.fetchWeatherSync(applicationContext)
            } else {
                Log.d(TAG, "Weather data fresh - re-rendering all widgets natively")
                WidgetUtils.rerenderAllWidgetsNative(applicationContext)
            }

            // The widget still shows another place: try again soon, a few times
            if (WeatherFetcher.isForecastForOtherPlace(applicationContext) && runAttemptCount < MAX_RETRIES) {
                return Result.retry()
            }
            return Result.success()
        } catch (e: Exception) {
            Log.e(TAG, "Weather update failed", e)
            return Result.retry()
        }
    }
}
