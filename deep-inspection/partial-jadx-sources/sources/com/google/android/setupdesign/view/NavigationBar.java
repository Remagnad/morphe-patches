package com.google.android.setupdesign.view;

import android.content.Context;
import android.content.res.TypedArray;
import android.graphics.Color;
import android.util.AttributeSet;
import android.view.ContextThemeWrapper;
import android.view.View;
import android.widget.Button;
import android.widget.LinearLayout;
import com.sec.android.app.launcher.R;
import o7.d;

/* JADX INFO: loaded from: classes.dex */
public class NavigationBar extends LinearLayout implements View.OnClickListener {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public Button f5500e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public Button f5501h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public Button f5502i;

    /* JADX WARN: Illegal instructions before constructor call */
    public NavigationBar(Context context, AttributeSet attributeSet) {
        TypedArray typedArrayObtainStyledAttributes = context.obtainStyledAttributes(new int[]{R.attr.sudNavBarTheme, android.R.attr.colorForeground, android.R.attr.colorBackground});
        int resourceId = typedArrayObtainStyledAttributes.getResourceId(0, 0);
        if (resourceId == 0) {
            float[] fArr = new float[3];
            float[] fArr2 = new float[3];
            Color.colorToHSV(typedArrayObtainStyledAttributes.getColor(1, 0), fArr);
            Color.colorToHSV(typedArrayObtainStyledAttributes.getColor(2, 0), fArr2);
            resourceId = fArr[2] > fArr2[2] ? R.style.SudNavBarThemeDark : R.style.SudNavBarThemeLight;
        }
        typedArrayObtainStyledAttributes.recycle();
        super(new ContextThemeWrapper(context, resourceId), attributeSet);
        if (isInEditMode()) {
            return;
        }
        View.inflate(getContext(), R.layout.sud_navbar_view, this);
        this.f5500e = (Button) findViewById(R.id.sud_navbar_next);
        this.f5501h = (Button) findViewById(R.id.sud_navbar_back);
        this.f5502i = (Button) findViewById(R.id.sud_navbar_more);
    }

    public Button getBackButton() {
        return this.f5501h;
    }

    public Button getMoreButton() {
        return this.f5502i;
    }

    public Button getNextButton() {
        return this.f5500e;
    }

    @Override // android.view.View.OnClickListener
    public final void onClick(View view) {
    }

    public void setNavigationBarListener(d dVar) {
    }
}
