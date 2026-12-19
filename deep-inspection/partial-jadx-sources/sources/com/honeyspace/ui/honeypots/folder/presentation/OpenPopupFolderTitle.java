package com.honeyspace.ui.honeypots.folder.presentation;

import android.content.Context;
import android.util.AttributeSet;
import androidx.databinding.DataBindingUtil;
import bb.u;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.sec.android.app.launcher.R;
import gi.k;
import hb.i0;

/* JADX INFO: loaded from: classes2.dex */
public final class OpenPopupFolderTitle extends OpenFolderTitle {

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final String f6823j;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public OpenPopupFolderTitle(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        k.m(context, "context");
        this.f6823j = "OpenPopupFolderTitle";
    }

    @Override // com.honeyspace.ui.honeypots.folder.presentation.OpenFolderTitle
    public final void a() {
        u uVar = (u) DataBindingUtil.getBinding(this);
        if (uVar != null) {
            i0 i0Var = uVar.f3746h;
            e(i0Var != null ? i0Var.H : null);
        }
    }

    @Override // com.honeyspace.ui.honeypots.folder.presentation.OpenFolderTitle
    public final void b() {
    }

    @Override // com.honeyspace.ui.honeypots.folder.presentation.OpenFolderTitle
    public final void d() {
        u uVar = (u) DataBindingUtil.getBinding(this);
        if (uVar != null) {
            LogTagBuildersKt.info(this, "focus out update vm title " + ((Object) getText()));
            i0 i0Var = uVar.f3746h;
            if (i0Var == null || k.d(getText().toString(), i0Var.f13095v.getValue())) {
                return;
            }
            i0Var.w1(getText().toString());
            i0Var.f13061b0.invoke(Integer.valueOf(i0Var.f13069i));
        }
    }

    @Override // com.honeyspace.ui.honeypots.folder.presentation.OpenFolderTitle, android.view.View, com.honeyspace.common.log.LogTag
    public String getTag() {
        return this.f6823j;
    }

    @Override // com.honeyspace.ui.honeypots.folder.presentation.OpenFolderTitle, android.view.View
    public final void onFinishInflate() {
        super.onFinishInflate();
        setTextSize(0, getContext().getResources().getDimension(R.dimen.title_text_size_popup));
    }
}
