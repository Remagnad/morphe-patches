package com.samsung.app.honeyspace.edge.cocktailsettings.widget;

import android.content.Context;
import android.util.AttributeSet;
import androidx.appcompat.widget.SeslSeekBar;
import s2.c0;

/* JADX INFO: loaded from: classes2.dex */
public class LevelSeekBarPreference extends SeekBarPreference {
    public LevelSeekBarPreference(Context context, AttributeSet attributeSet, int i6, int i10) {
        super(context, attributeSet, i6, i10);
    }

    @Override // com.samsung.app.honeyspace.edge.cocktailsettings.widget.SeekBarPreference, androidx.preference.Preference
    public final void u(c0 c0Var) {
        super.u(c0Var);
        SeslSeekBar seslSeekBar = this.f7994j0;
        if (seslSeekBar == null) {
            return;
        }
        seslSeekBar.setMode(8);
    }

    public LevelSeekBarPreference(Context context, AttributeSet attributeSet, int i6) {
        this(context, attributeSet, i6, 0);
    }

    public LevelSeekBarPreference(Context context, AttributeSet attributeSet) {
        this(context, attributeSet, 0);
    }

    public LevelSeekBarPreference(Context context) {
        this(context, null);
    }
}
