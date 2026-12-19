package eb;

import android.app.Dialog;
import android.content.Context;
import android.provider.Settings;
import android.view.LayoutInflater;
import android.view.Window;
import android.view.WindowManager;
import androidx.databinding.DataBindingUtil;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.transition.data.AppTransitionParams;
import com.honeyspace.ui.honeypots.folder.presentation.DialogFolderContainer;
import com.sec.android.app.launcher.R;
import kotlinx.coroutines.flow.Flow;
import kotlinx.coroutines.flow.FlowKt;

/* JADX INFO: loaded from: classes2.dex */
public final class w0 extends Dialog implements LogTag {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final boolean f9603e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final String f9604h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public um.a f9605i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public um.a f9606j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public um.a f9607k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final DialogFolderContainer f9608l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public boolean f9609m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final Flow f9610n;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public w0(Context context, LayoutInflater layoutInflater, hb.i0 i0Var, boolean z2) {
        DialogFolderContainer dialogFolderContainer;
        super(context, R.style.DialogFolderStyle);
        gi.k.m(context, "context");
        gi.k.m(layoutInflater, "layoutInflater");
        this.f9603e = true;
        this.f9604h = "DialogFolder";
        if (z2) {
            bb.a aVar = (bb.a) DataBindingUtil.inflate(layoutInflater, R.layout.dialog_folder_container, null, false);
            aVar.c(i0Var);
            dialogFolderContainer = aVar.f3678h;
        } else {
            dialogFolderContainer = new DialogFolderContainer(context, null);
        }
        gi.k.l(dialogFolderContainer, "if (isFullType) DataBind…gFolderContainer(context)");
        this.f9608l = dialogFolderContainer;
        this.f9610n = FlowKt.callbackFlow(new r0(context, this, null));
        WindowManager.LayoutParams layoutParams = new WindowManager.LayoutParams((i0Var.P == 4 || !Settings.canDrawOverlays(getContext())) ? 2226 : 2038, AppTransitionParams.TransitionParams.FLAG_ALPHA, -3);
        layoutParams.token = null;
        layoutParams.windowAnimations = 0;
        layoutParams.setFitInsetsTypes(0);
        layoutParams.softInputMode = 48;
        layoutParams.layoutInDisplayCutoutMode = 3;
        Window window = getWindow();
        if (window != null) {
            window.setAttributes(layoutParams);
            window.setStatusBarColor(0);
            window.setNavigationBarColor(0);
            window.setNavigationBarContrastEnforced(false);
        }
        dialogFolderContainer.setDismissDialog(new p0(this, 0));
        dialogFolderContainer.setSupportRootBlur(z2);
        setContentView(dialogFolderContainer);
    }

    @Override // android.app.Dialog, android.content.DialogInterface
    public final void dismiss() {
        LogTagBuildersKt.info(this, "dismiss");
        super.dismiss();
        um.a aVar = this.f9605i;
        if (aVar != null) {
            aVar.mo181invoke();
        }
    }

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return this.f9604h;
    }

    @Override // android.app.Dialog, android.view.Window.Callback
    public final void onAttachedToWindow() {
        LogTagBuildersKt.info(this, "onAttachedToWindow");
        super.onAttachedToWindow();
    }

    @Override // android.app.Dialog
    public final void onBackPressed() {
        LogTagBuildersKt.info(this, "onBackPressed");
        um.a aVar = this.f9607k;
        if (aVar != null) {
            aVar.mo181invoke();
        }
    }

    @Override // android.app.Dialog, android.view.Window.Callback
    public final void onDetachedFromWindow() {
        LogTagBuildersKt.info(this, "onDetachedFromWindow");
        super.onDetachedFromWindow();
    }

    @Override // android.app.Dialog
    public final void onStart() {
        LogTagBuildersKt.info(this, "onStart");
        super.onStart();
        um.a aVar = this.f9606j;
        if (aVar != null) {
            aVar.mo181invoke();
        }
    }
}
