package com.honeyspace.search.ui.honeypot.presentation.content.animatable;

import android.content.Context;
import android.util.AttributeSet;
import androidx.recyclerview.widget.RecyclerView;
import com.google.api.client.http.HttpStatusCodes;
import gi.k;

/* JADX INFO: loaded from: classes.dex */
public final class AnimatableRecyclerView extends RecyclerView {

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public static final /* synthetic */ int f6339h = 0;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final int f6340e;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public AnimatableRecyclerView(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        k.m(context, "context");
        this.f6340e = HttpStatusCodes.STATUS_CODE_BAD_REQUEST;
    }
}
