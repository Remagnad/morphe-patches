package io.branch.search;

import android.content.Context;
import android.util.AttributeSet;
import android.widget.ScrollView;
import fm.g;

/* JADX INFO: loaded from: classes2.dex */
public class BranchDeepViewFragment$PercentScrollView extends ScrollView {
    public BranchDeepViewFragment$PercentScrollView(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
    }

    @Override // android.widget.ScrollView, android.widget.FrameLayout, android.view.View
    public final void onMeasure(int i6, int i10) {
        super.onMeasure(i6, g.c(getResources(), i10, 0.45f));
    }
}
