package androidx.constraintlayout.widget;

import android.content.Context;
import android.graphics.Canvas;
import android.util.AttributeSet;
import android.view.View;

/* JADX INFO: loaded from: classes.dex */
public class Guideline extends View {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public boolean f1464e;

    public Guideline(Context context) {
        super(context);
        this.f1464e = true;
        super.setVisibility(8);
    }

    @Override // android.view.View
    public final void draw(Canvas canvas) {
    }

    @Override // android.view.View
    public final void onMeasure(int i6, int i10) {
        setMeasuredDimension(0, 0);
    }

    public void setFilterRedundantCalls(boolean z2) {
        this.f1464e = z2;
    }

    public void setGuidelineBegin(int i6) {
        d dVar = (d) getLayoutParams();
        if (this.f1464e && dVar.f1480a == i6) {
            return;
        }
        dVar.f1480a = i6;
        setLayoutParams(dVar);
    }

    public void setGuidelineEnd(int i6) {
        d dVar = (d) getLayoutParams();
        if (this.f1464e && dVar.f1482b == i6) {
            return;
        }
        dVar.f1482b = i6;
        setLayoutParams(dVar);
    }

    public void setGuidelinePercent(float f10) {
        d dVar = (d) getLayoutParams();
        if (this.f1464e && dVar.f1484c == f10) {
            return;
        }
        dVar.f1484c = f10;
        setLayoutParams(dVar);
    }

    @Override // android.view.View
    public void setVisibility(int i6) {
    }

    public Guideline(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        this.f1464e = true;
        super.setVisibility(8);
    }
}
