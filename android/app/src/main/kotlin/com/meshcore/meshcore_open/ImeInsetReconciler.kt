package com.meshcore.meshcore_open

import android.view.View
import androidx.core.view.ViewCompat
import androidx.core.view.WindowInsetsAnimationCompat
import androidx.core.view.WindowInsetsCompat

// Flutter 3.47's ImeSyncDeferringInsetsCallback saves the insets that arrive
// after onPrepare and re-dispatches that snapshot from onEnd. Leaving the
// app with the keyboard open and coming back runs an IME animation that
// captures nothing (Android already dispatched "IME hidden"), so onEnd
// re-dispatches the previous snapshot: the open keyboard. MediaQuery
// viewInsets.bottom sticks at that height after the keyboard is gone.
//
// This callback sits on the decor view and lets the animation continue into
// the Flutter view. Posting requestApplyInsets from onEnd runs after that
// re-dispatch. The engine callback is no longer animating, so the insets
// Android has now (IME hidden) replace the stale ones.
class ImeInsetReconciler(private val decorView: View) {
    private val applyInsets = Runnable { ViewCompat.requestApplyInsets(decorView) }

    private val callback =
        object : WindowInsetsAnimationCompat.Callback(
            WindowInsetsAnimationCompat.Callback.DISPATCH_MODE_CONTINUE_ON_SUBTREE,
        ) {
            override fun onProgress(
                insets: WindowInsetsCompat,
                runningAnimations: MutableList<WindowInsetsAnimationCompat>,
            ): WindowInsetsCompat = insets

            override fun onEnd(animation: WindowInsetsAnimationCompat) {
                if (animation.typeMask and WindowInsetsCompat.Type.ime() == 0) return
                decorView.post(applyInsets)
            }
        }

    fun install() {
        ViewCompat.setWindowInsetsAnimationCallback(decorView, callback)
    }

    fun requestApply() {
        decorView.post(applyInsets)
    }

    fun remove() {
        decorView.removeCallbacks(applyInsets)
        ViewCompat.setWindowInsetsAnimationCallback(decorView, null)
    }
}
