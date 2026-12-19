package com.honeyspace.ui.common.util;

import android.content.ContentResolver;
import android.content.Context;
import android.content.Intent;
import android.provider.Settings;
import android.text.TextUtils;
import android.view.View;
import android.view.ViewTreeObserver;
import android.widget.Button;
import com.google.android.material.snackbar.SnackbarContentLayout;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.log.SALogging;
import com.honeyspace.sdk.ComponentConstants;
import com.honeyspace.sdk.source.CommonSettingsDataSource;
import com.honeyspace.sdk.source.entity.BaseItem;
import com.honeyspace.sdk.source.entity.FolderItem;
import com.honeyspace.sdk.source.entity.StackedWidgetItem;
import com.honeyspace.sdk.source.entity.WidgetItem;
import com.honeyspace.transition.data.AppTransitionParams;
import com.honeyspace.ui.common.R;
import gi.k;
import java.util.ArrayList;
import x6.h;
import x6.j;
import x6.l;
import x6.o;
import x6.r;
import y0.n0;

/* JADX INFO: loaded from: classes2.dex */
public final class EditLockPopup implements LogTag {
    private static int firstBottom;
    public static Context popupContext;
    private static o snackBar;
    public static final EditLockPopup INSTANCE = new EditLockPopup();
    private static final String tag = "EditLockPopup";
    private static final mm.d saLogging$delegate = k.G(EditLockPopup$saLogging$2.INSTANCE);

    private EditLockPopup() {
    }

    public static /* synthetic */ void createAndShow$default(EditLockPopup editLockPopup, Context context, View view, boolean z2, BaseItem baseItem, int i6, Object obj) {
        if ((i6 & 4) != 0) {
            z2 = false;
        }
        if ((i6 & 8) != 0) {
            baseItem = null;
        }
        editLockPopup.createAndShow(context, view, z2, baseItem);
    }

    private final o createSnackBar(Context context, View view, boolean z2, BaseItem baseItem) {
        o oVarG = o.g(null, view, context.getString(R.string.home_screen_layout_is_locked));
        j jVar = new j() { // from class: com.honeyspace.ui.common.util.EditLockPopup$createSnackBar$snackBar$1
            @Override // x6.j
            public void onDismissed(o oVar, int i6) {
                EditLockPopup.snackBar = null;
                EditLockPopup.firstBottom = 0;
            }
        };
        if (oVarG.f25212n == null) {
            oVarG.f25212n = new ArrayList();
        }
        oVarG.f25212n.add(jVar);
        final l lVar = oVarG.f25201c;
        if (z2) {
            k.l(lVar, "createSnackBar$lambda$4$lambda$3");
            if (!n0.c(lVar) || lVar.isLayoutRequested()) {
                lVar.addOnLayoutChangeListener(new View.OnLayoutChangeListener() { // from class: com.honeyspace.ui.common.util.EditLockPopup$createSnackBar$lambda$4$lambda$3$$inlined$doOnLayout$1
                    @Override // android.view.View.OnLayoutChangeListener
                    public void onLayoutChange(View view2, int i6, int i10, int i11, int i12, int i13, int i14, int i15, int i16) {
                        k.m(view2, "view");
                        view2.removeOnLayoutChangeListener(this);
                        EditLockPopup editLockPopup = EditLockPopup.INSTANCE;
                        EditLockPopup.firstBottom = lVar.getBottom();
                    }
                });
            } else {
                firstBottom = lVar.getBottom();
            }
            lVar.getViewTreeObserver().addOnGlobalLayoutListener(new ViewTreeObserver.OnGlobalLayoutListener() { // from class: com.honeyspace.ui.common.util.b
                @Override // android.view.ViewTreeObserver.OnGlobalLayoutListener
                public final void onGlobalLayout() {
                    EditLockPopup.createSnackBar$lambda$4$lambda$3$lambda$2(lVar);
                }
            });
        }
        String string = context.getString(R.string.quick_option_widget_settings);
        androidx.picker.widget.o oVar = new androidx.picker.widget.o(oVarG, context, 3, baseItem);
        Button actionView = ((SnackbarContentLayout) lVar.getChildAt(0)).getActionView();
        ((SnackbarContentLayout) lVar.getChildAt(0)).setBackground(lVar.getResources().getDrawable(com.sec.android.app.launcher.R.drawable.sem_snackbar_action_frame_mtrl));
        if (TextUtils.isEmpty(string)) {
            actionView.setVisibility(8);
            actionView.setOnClickListener(null);
            oVarG.f25217u = false;
        } else {
            oVarG.f25217u = true;
            actionView.setVisibility(0);
            actionView.setText(string);
            actionView.setOnClickListener(new v1.d(7, oVarG, oVar));
            Context context2 = oVarG.f25200b;
            int dimensionPixelSize = context2.getResources().getDimensionPixelSize(com.sec.android.app.launcher.R.dimen.sesl_design_snackbar_action_text_size);
            float f10 = context2.getResources().getConfiguration().fontScale;
            if (f10 > 1.2f) {
                actionView.setTextSize(0, (dimensionPixelSize / f10) * 1.2f);
            }
            ContentResolver contentResolver = context2.getContentResolver();
            k9.c.D0(actionView, contentResolver != null && Settings.System.getInt(contentResolver, "show_button_background", 0) == 1);
        }
        ((SnackbarContentLayout) lVar.getChildAt(0)).getActionView().setTextColor(context.getResources().getColor(R.color.edit_lock_popup_action_text_color));
        return oVarG;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void createSnackBar$lambda$4$lambda$3$lambda$2(View view) {
        k.m(view, "$this_with");
        view.setTranslationY(firstBottom - view.getBottom());
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void createSnackBar$lambda$6(o oVar, Context context, BaseItem baseItem, View view) {
        k.m(oVar, "$snackBar");
        k.m(context, "$context");
        oVar.a(3);
        EditLockPopup editLockPopup = INSTANCE;
        editLockPopup.startSettings(context);
        if (baseItem != null) {
            editLockPopup.insertSALogging(baseItem);
        }
    }

    private final String getLoggingEventId(BaseItem baseItem) {
        if (baseItem instanceof WidgetItem ? true : baseItem instanceof StackedWidgetItem) {
            return SALogging.Constants.Event.LOCK_HOME_MOVE_WIDGET;
        }
        return baseItem instanceof FolderItem ? SALogging.Constants.Event.LOCK_HOME_MOVE_FOLDER : SALogging.Constants.Event.LOCK_HOME_MOVE_APP;
    }

    private final SALogging getSaLogging() {
        return (SALogging) saLogging$delegate.getValue();
    }

    private final void insertSALogging(BaseItem baseItem) {
        SALogging.insertEventLog$default(getSaLogging(), getPopupContext(), SALogging.Constants.Screen.HOME_SELECTED, getLoggingEventId(baseItem), 0L, null, null, 56, null);
    }

    private final void startSettings(Context context) {
        Intent intent = new Intent();
        intent.setClassName(context, ComponentConstants.HOMESCREEN_SETTING_CLASS);
        intent.addFlags(AppTransitionParams.TransitionParams.FLAG_WIDGET_ANIM);
        intent.putExtra(ComponentConstants.SETTINGS_FRAGMENT_ARGS_KEY, CommonSettingsDataSource.Constants.KEY_LOCK_SCREEN_LAYOUT);
        context.startActivity(intent);
    }

    public final void createAndShow(Context context, View view, boolean z2, BaseItem baseItem) {
        k.m(context, "context");
        k.m(view, "rootView");
        LogTagBuildersKt.info(this, "createAndShow");
        setPopupContext(context);
        o oVarCreateSnackBar = createSnackBar(context, view, z2, baseItem);
        oVarCreateSnackBar.h();
        snackBar = oVarCreateSnackBar;
    }

    public final Context getPopupContext() {
        Context context = popupContext;
        if (context != null) {
            return context;
        }
        k.Z("popupContext");
        throw null;
    }

    @Override // com.honeyspace.common.log.LogTag
    public String getTag() {
        return tag;
    }

    public final boolean isShown() {
        boolean zC;
        o oVar = snackBar;
        if (oVar == null) {
            return false;
        }
        r rVarB = r.b();
        h hVar = oVar.f25214p;
        synchronized (rVarB.f25223a) {
            zC = rVarB.c(hVar);
        }
        return zC;
    }

    public final void setPopupContext(Context context) {
        k.m(context, "<set-?>");
        popupContext = context;
    }
}
