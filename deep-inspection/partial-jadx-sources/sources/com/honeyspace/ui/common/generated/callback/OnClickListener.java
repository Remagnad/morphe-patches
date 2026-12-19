package com.honeyspace.ui.common.generated.callback;

import android.view.View;

/* JADX INFO: loaded from: classes2.dex */
public final class OnClickListener implements View.OnClickListener {
    final Listener mListener;
    final int mSourceId;

    public interface Listener {
        void _internalCallbackOnClick(int i6, View view);
    }

    public OnClickListener(Listener listener, int i6) {
        this.mListener = listener;
        this.mSourceId = i6;
    }

    @Override // android.view.View.OnClickListener
    public void onClick(View view) {
        this.mListener._internalCallbackOnClick(this.mSourceId, view);
    }
}
