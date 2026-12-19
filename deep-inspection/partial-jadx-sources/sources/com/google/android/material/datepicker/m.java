package com.google.android.material.datepicker;

import android.content.Context;
import android.content.res.ColorStateList;
import android.graphics.Rect;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.InsetDrawable;
import android.graphics.drawable.RippleDrawable;
import android.icu.text.DateFormat;
import android.icu.util.TimeZone;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.BaseAdapter;
import android.widget.TextView;
import com.sec.android.app.launcher.R;
import java.util.Calendar;
import java.util.Date;
import java.util.Locale;
import java.util.WeakHashMap;
import y0.k0;
import y0.y0;

/* JADX INFO: loaded from: classes.dex */
public final class m extends BaseAdapter {

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public static final int f5185j = r.c(null).getMaximum(4);

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public static final int f5186k = (r.c(null).getMaximum(7) + r.c(null).getMaximum(5)) - 1;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final l f5187e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public android.support.v4.media.u f5188h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final c f5189i;

    public m(l lVar, c cVar) {
        this.f5187e = lVar;
        this.f5189i = cVar;
        throw null;
    }

    public final int a() {
        int firstDayOfWeek = this.f5189i.f5162k;
        l lVar = this.f5187e;
        Calendar calendar = lVar.f5178e;
        int i6 = calendar.get(7);
        if (firstDayOfWeek <= 0) {
            firstDayOfWeek = calendar.getFirstDayOfWeek();
        }
        int i10 = i6 - firstDayOfWeek;
        return i10 < 0 ? i10 + lVar.f5181j : i10;
    }

    @Override // android.widget.Adapter
    /* JADX INFO: renamed from: b, reason: merged with bridge method [inline-methods] */
    public final Long getItem(int i6) {
        if (i6 < a()) {
            return null;
        }
        int iA = a();
        l lVar = this.f5187e;
        if (i6 > (iA + lVar.f5182k) - 1) {
            return null;
        }
        int iA2 = (i6 - a()) + 1;
        Calendar calendarA = r.a(lVar.f5178e);
        calendarA.set(5, iA2);
        return Long.valueOf(calendarA.getTimeInMillis());
    }

    public final void c(TextView textView, long j10) {
        if (textView == null) {
            return;
        }
        if (j10 >= ((e) this.f5189i.f5160i).f5165e) {
            textView.setEnabled(true);
            throw null;
        }
        textView.setEnabled(false);
        v0.c cVar = (v0.c) this.f5188h.f630g;
        cVar.getClass();
        w6.h hVar = new w6.h();
        w6.h hVar2 = new w6.h();
        w6.k kVar = (w6.k) cVar.f24167g;
        hVar.setShapeAppearanceModel(kVar);
        hVar2.setShapeAppearanceModel(kVar);
        hVar.k((ColorStateList) cVar.f24165e);
        float f10 = cVar.f24162b;
        ColorStateList colorStateList = (ColorStateList) cVar.f24166f;
        hVar.f24705e.f24694k = f10;
        hVar.invalidateSelf();
        w6.g gVar = hVar.f24705e;
        if (gVar.f24687d != colorStateList) {
            gVar.f24687d = colorStateList;
            hVar.onStateChange(hVar.getState());
        }
        ColorStateList colorStateList2 = (ColorStateList) cVar.f24164d;
        textView.setTextColor(colorStateList2);
        RippleDrawable rippleDrawable = new RippleDrawable(colorStateList2.withAlpha(30), hVar, hVar2);
        Rect rect = (Rect) cVar.f24163c;
        InsetDrawable insetDrawable = new InsetDrawable((Drawable) rippleDrawable, rect.left, rect.top, rect.right, rect.bottom);
        WeakHashMap weakHashMap = y0.f25901a;
        k0.q(textView, insetDrawable);
    }

    @Override // android.widget.Adapter
    public final int getCount() {
        return f5186k;
    }

    @Override // android.widget.Adapter
    public final long getItemId(int i6) {
        return i6 / this.f5187e.f5181j;
    }

    /* JADX WARN: Code duplicated, block: B:18:0x00ca  */
    @Override // android.widget.Adapter
    public final View getView(int i6, View view, ViewGroup viewGroup) {
        Context context = viewGroup.getContext();
        if (this.f5188h == null) {
            this.f5188h = new android.support.v4.media.u(context, 1);
        }
        TextView textView = (TextView) view;
        if (view == null) {
            textView = (TextView) LayoutInflater.from(viewGroup.getContext()).inflate(R.layout.mtrl_calendar_day, viewGroup, false);
        }
        int iA = i6 - a();
        if (iA >= 0) {
            l lVar = this.f5187e;
            if (iA >= lVar.f5182k) {
                textView.setVisibility(8);
                textView.setEnabled(false);
            } else {
                int i10 = iA + 1;
                textView.setTag(lVar);
                textView.setText(String.format(textView.getResources().getConfiguration().locale, "%d", Integer.valueOf(i10)));
                Calendar calendarA = r.a(lVar.f5178e);
                calendarA.set(5, i10);
                long timeInMillis = calendarA.getTimeInMillis();
                Calendar calendarB = r.b();
                calendarB.set(5, 1);
                Calendar calendarA2 = r.a(calendarB);
                calendarA2.get(2);
                int i11 = calendarA2.get(1);
                calendarA2.getMaximum(7);
                calendarA2.getActualMaximum(5);
                calendarA2.getTimeInMillis();
                if (lVar.f5180i == i11) {
                    DateFormat instanceForSkeleton = DateFormat.getInstanceForSkeleton("MMMEd", Locale.getDefault());
                    instanceForSkeleton.setTimeZone(TimeZone.getTimeZone("UTC"));
                    textView.setContentDescription(instanceForSkeleton.format(new Date(timeInMillis)));
                } else {
                    DateFormat instanceForSkeleton2 = DateFormat.getInstanceForSkeleton("yMMMEd", Locale.getDefault());
                    instanceForSkeleton2.setTimeZone(TimeZone.getTimeZone("UTC"));
                    textView.setContentDescription(instanceForSkeleton2.format(new Date(timeInMillis)));
                }
                textView.setVisibility(0);
                textView.setEnabled(true);
            }
        } else {
            textView.setVisibility(8);
            textView.setEnabled(false);
        }
        Long item = getItem(i6);
        if (item != null) {
            c(textView, item.longValue());
        }
        return textView;
    }

    @Override // android.widget.BaseAdapter, android.widget.Adapter
    public final boolean hasStableIds() {
        return true;
    }
}
