package com.honeyspace.ui.common.databinding;

import android.graphics.Insets;
import android.graphics.drawable.Drawable;
import android.util.SparseIntArray;
import android.view.View;
import android.widget.FrameLayout;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.TextView;
import androidx.databinding.DataBindingComponent;
import androidx.databinding.ViewDataBinding;
import androidx.databinding.adapters.ImageViewBindingAdapter;
import androidx.databinding.adapters.TextViewBindingAdapter;
import androidx.databinding.adapters.ViewBindingAdapter;
import androidx.lifecycle.LiveData;
import com.android.systemui.shared.system.QuickStepContract;
import com.honeyspace.ui.common.BR;
import com.honeyspace.ui.common.BindingAdapters;
import com.honeyspace.ui.common.MultiSelectPanel;
import com.honeyspace.ui.common.R;
import com.honeyspace.ui.common.generated.callback.OnClickListener;
import com.honeyspace.ui.common.model.LayoutInfo;
import com.honeyspace.ui.common.model.LayoutStyle;
import k9.c;

/* JADX INFO: loaded from: classes2.dex */
public class MultiSelectPanelBindingImpl extends MultiSelectPanelBinding implements OnClickListener.Listener {
    private static final ViewDataBinding.IncludedLayouts sIncludes = null;
    private static final SparseIntArray sViewsWithIds = null;
    private final View.OnClickListener mCallback1;
    private final View.OnClickListener mCallback2;
    private final View.OnClickListener mCallback3;
    private long mDirtyFlags;

    public MultiSelectPanelBindingImpl(DataBindingComponent dataBindingComponent, View view) {
        this(dataBindingComponent, view, ViewDataBinding.mapBindings(dataBindingComponent, view, 11, sIncludes, sViewsWithIds));
    }

    private boolean onChangeVmCreateFolderButtonEnabled(LiveData<Boolean> liveData, int i6) {
        if (i6 != BR._all) {
            return false;
        }
        synchronized (this) {
            this.mDirtyFlags |= 1;
        }
        return true;
    }

    private boolean onChangeVmMultiSelectPanelProgress(LiveData<Float> liveData, int i6) {
        if (i6 != BR._all) {
            return false;
        }
        synchronized (this) {
            this.mDirtyFlags |= 16;
        }
        return true;
    }

    private boolean onChangeVmRemoveButtonEnabled(LiveData<Boolean> liveData, int i6) {
        if (i6 != BR._all) {
            return false;
        }
        synchronized (this) {
            this.mDirtyFlags |= 8;
        }
        return true;
    }

    private boolean onChangeVmUninstallButtonEnabled(LiveData<Boolean> liveData, int i6) {
        if (i6 != BR._all) {
            return false;
        }
        synchronized (this) {
            this.mDirtyFlags |= 2;
        }
        return true;
    }

    private boolean onChangeVmUninstallButtonName(LiveData<String> liveData, int i6) {
        if (i6 != BR._all) {
            return false;
        }
        synchronized (this) {
            this.mDirtyFlags |= 4;
        }
        return true;
    }

    @Override // com.honeyspace.ui.common.generated.callback.OnClickListener.Listener
    public final void _internalCallbackOnClick(int i6, View view) {
        if (i6 == 1) {
            MultiSelectPanel multiSelectPanel = this.mVm;
            if (multiSelectPanel != null) {
                multiSelectPanel.onUninstallButtonClick();
                return;
            }
            return;
        }
        if (i6 == 2) {
            MultiSelectPanel multiSelectPanel2 = this.mVm;
            if (multiSelectPanel2 != null) {
                multiSelectPanel2.onRemoveButtonClick();
                return;
            }
            return;
        }
        if (i6 != 3) {
            return;
        }
        MultiSelectPanel multiSelectPanel3 = this.mVm;
        if (multiSelectPanel3 != null) {
            multiSelectPanel3.onCreateFolderButtonClick();
        }
    }

    /* JADX WARN: Code duplicated, block: B:106:0x0211 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:107:0x0213  */
    /* JADX WARN: Code duplicated, block: B:108:0x0220  */
    /* JADX WARN: Code duplicated, block: B:111:0x022c  */
    /* JADX WARN: Code duplicated, block: B:112:0x0233  */
    /* JADX WARN: Code duplicated, block: B:115:0x023b A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:116:0x023d  */
    /* JADX WARN: Code duplicated, block: B:117:0x0241  */
    /* JADX WARN: Code duplicated, block: B:120:0x0247  */
    /* JADX WARN: Code duplicated, block: B:121:0x024a  */
    /* JADX WARN: Code duplicated, block: B:124:0x025b A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:125:0x025d  */
    /* JADX WARN: Code duplicated, block: B:126:0x0262  */
    /* JADX WARN: Code duplicated, block: B:129:0x026a  */
    /* JADX WARN: Code duplicated, block: B:130:0x0271  */
    /* JADX WARN: Code duplicated, block: B:145:0x02ea A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:146:0x02ec  */
    /* JADX WARN: Code duplicated, block: B:147:0x02f1  */
    /* JADX WARN: Code duplicated, block: B:149:0x02f5  */
    /* JADX WARN: Code duplicated, block: B:150:0x02f8  */
    /* JADX WARN: Code duplicated, block: B:151:0x02fa  */
    /* JADX WARN: Code duplicated, block: B:154:0x0305 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:156:0x0308  */
    /* JADX WARN: Code duplicated, block: B:158:0x030d  */
    /* JADX WARN: Code duplicated, block: B:161:0x031a  */
    /* JADX WARN: Code duplicated, block: B:163:0x032a  */
    /* JADX WARN: Code duplicated, block: B:165:0x0331  */
    /* JADX WARN: Code duplicated, block: B:168:0x03dc  */
    /* JADX WARN: Code duplicated, block: B:176:0x0410  */
    /* JADX WARN: Code duplicated, block: B:178:0x041d  */
    /* JADX WARN: Code duplicated, block: B:181:0x042e  */
    /* JADX WARN: Code duplicated, block: B:184:0x043d  */
    /* JADX WARN: Code duplicated, block: B:186:0x044f  */
    /* JADX WARN: Code duplicated, block: B:193:? A[RETURN, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:194:? A[RETURN, SYNTHETIC] */
    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r0v26, types: [android.widget.LinearLayout] */
    /* JADX WARN: Type inference failed for: r0v35, types: [android.widget.LinearLayout] */
    /* JADX WARN: Type inference failed for: r15v1 */
    /* JADX WARN: Type inference failed for: r15v2, types: [int] */
    /* JADX WARN: Type inference failed for: r15v5 */
    /* JADX WARN: Type inference failed for: r3v21, types: [android.widget.LinearLayout] */
    @Override // androidx.databinding.ViewDataBinding
    public void executeBindings() {
        long j10;
        float f10;
        float f11;
        float f12;
        float f13;
        Drawable drawable;
        Drawable drawableE;
        LayoutInfo layoutInfo;
        String str;
        LayoutStyle layoutStyle;
        Drawable drawable2;
        Drawable drawable3;
        int i6;
        int i10;
        int i11;
        boolean zSafeUnbox;
        int colorFromResource;
        boolean z2;
        int colorFromResource2;
        int i12;
        int i13;
        ?? r15;
        boolean z3;
        boolean z9;
        boolean zIsLandscape;
        int i14;
        int i15;
        int i16;
        int i17;
        int i18;
        int multiselectPanelTopMargin;
        long j11;
        int i19;
        long j12;
        float f14;
        Drawable drawableE2;
        Drawable drawableE3;
        Drawable backgroundDrawable;
        int colorFromResource3;
        int iSafeUnbox;
        int multiselectPanelHeight;
        long j13;
        int multiselectPanelTextSize;
        int multiselectPanelHorizontalMargin;
        int multiselectPanelButtonTextMarginStart;
        int multiselectPanelButtonImageSize;
        boolean z10;
        float f15;
        boolean zSafeUnbox2;
        String value;
        long j14;
        boolean zSafeUnbox3;
        LiveData<Float> multiSelectPanelProgress;
        Float value2;
        LiveData<Boolean> removeButtonEnabled;
        Boolean value3;
        long j15;
        boolean zIsDarkFont;
        Integer removeShow;
        long j16;
        long j17;
        synchronized (this) {
            j10 = this.mDirtyFlags;
            this.mDirtyFlags = 0L;
        }
        MultiSelectPanel multiSelectPanel = this.mVm;
        float fSafeUnbox = 0.0f;
        if ((127 & j10) != 0) {
            long j18 = j10 & 97;
            float f16 = 0.4f;
            if (j18 != 0) {
                LiveData<Boolean> createFolderButtonEnabled = multiSelectPanel != null ? multiSelectPanel.getCreateFolderButtonEnabled() : null;
                updateLiveDataRegistration(0, createFolderButtonEnabled);
                zSafeUnbox = ViewDataBinding.safeUnbox(createFolderButtonEnabled != null ? createFolderButtonEnabled.getValue() : null);
                if (j18 != 0) {
                    j10 |= zSafeUnbox ? QuickStepContract.SYSUI_STATE_BUBBLES_EXPANDED : QuickStepContract.SYSUI_STATE_ASSIST_GESTURE_CONSTRAINED;
                }
                f14 = zSafeUnbox ? 1.0f : 0.4f;
            } else {
                zSafeUnbox = false;
                f14 = 0.0f;
            }
            long j19 = j10 & 96;
            if (j19 != 0) {
                if (multiSelectPanel != null) {
                    backgroundDrawable = multiSelectPanel.getBackgroundDrawable();
                    zIsDarkFont = multiSelectPanel.isDarkFont();
                    layoutStyle = multiSelectPanel.getLayoutStyle();
                    removeShow = multiSelectPanel.getRemoveShow();
                } else {
                    zIsDarkFont = false;
                    backgroundDrawable = null;
                    layoutStyle = null;
                    removeShow = null;
                }
                if (j19 != 0) {
                    if (zIsDarkFont) {
                        j16 = j10 | 256 | QuickStepContract.SYSUI_STATE_SEARCH_DISABLED | QuickStepContract.SYSUI_STATE_IME_SHOWING | QuickStepContract.SYSUI_STATE_IME_SWITCHER_SHOWING | QuickStepContract.SYSUI_STATE_BACK_DISABLED;
                        j17 = QuickStepContract.SYSUI_STATE_IMMERSIVE_MODE;
                    } else {
                        j16 = j10 | 128 | 512 | QuickStepContract.SYSUI_STATE_ALLOW_GESTURE_IGNORING_BAR_VISIBILITY | QuickStepContract.SYSUI_STATE_MAGNIFICATION_OVERLAP | QuickStepContract.SYSUI_STATE_DEVICE_DOZING;
                        j17 = QuickStepContract.SYSUI_STATE_BUBBLES_MANAGE_MENU_EXPANDED;
                    }
                    j10 = j16 | j17;
                }
                colorFromResource3 = ViewDataBinding.getColorFromResource(this.multiSelectUninstall, zIsDarkFont ? R.color.text_dark_color : R.color.text_color);
                colorFromResource = zIsDarkFont ? ViewDataBinding.getColorFromResource(this.multiSelectCreateFolder, R.color.text_dark_color) : ViewDataBinding.getColorFromResource(this.multiSelectCreateFolder, R.color.text_color);
                z2 = !zIsDarkFont;
                colorFromResource2 = zIsDarkFont ? ViewDataBinding.getColorFromResource(this.multiSelectRemoveShortcut, R.color.text_dark_color) : ViewDataBinding.getColorFromResource(this.multiSelectRemoveShortcut, R.color.text_color);
                drawableE = c.E(this.multiSelectCreateFolderImageview.getContext(), zIsDarkFont ? R.drawable.homescreen_edit_selection_create_whitebg : R.drawable.homescreen_edit_selection_create);
                drawableE2 = zIsDarkFont ? c.E(this.multiSelectRemoveShortcutImageview.getContext(), R.drawable.homescreen_edit_selection_remove_whitebg) : c.E(this.multiSelectRemoveShortcutImageview.getContext(), R.drawable.homescreen_edit_selection_remove);
                drawableE3 = c.E(this.multiSelectUninstallImageview.getContext(), zIsDarkFont ? R.drawable.homescreen_edit_selection_uninstall_whitebg : R.drawable.homescreen_edit_selection_uninstall);
                iSafeUnbox = ViewDataBinding.safeUnbox(removeShow);
                if (layoutStyle != null) {
                    layoutInfo = layoutStyle.getLayoutInfo();
                    zIsLandscape = layoutStyle.isLandscape();
                } else {
                    layoutInfo = null;
                    zIsLandscape = false;
                }
                if ((j10 & 96) != 0) {
                    j10 = zIsLandscape ? j10 | 4096 | QuickStepContract.SYSUI_STATE_ONE_HANDED_ACTIVE : j10 | QuickStepContract.SYSUI_STATE_QUICK_SETTINGS_EXPANDED | QuickStepContract.SYSUI_STATE_DIALOG_SHOWING;
                }
                if (layoutInfo != null) {
                    multiselectPanelHeight = layoutInfo.getMultiselectPanelHeight();
                    multiselectPanelTextSize = layoutInfo.getMultiselectPanelTextSize();
                    multiselectPanelHorizontalMargin = layoutInfo.getMultiselectPanelHorizontalMargin();
                    multiselectPanelButtonTextMarginStart = layoutInfo.getMultiselectPanelButtonTextMarginStart();
                    multiselectPanelButtonImageSize = layoutInfo.getMultiselectPanelButtonImageSize();
                } else {
                    multiselectPanelHeight = 0;
                    multiselectPanelTextSize = 0;
                    multiselectPanelHorizontalMargin = 0;
                    multiselectPanelButtonTextMarginStart = 0;
                    multiselectPanelButtonImageSize = 0;
                }
                z10 = !zIsLandscape;
                j13 = 98;
            } else {
                drawableE = null;
                drawableE2 = null;
                drawableE3 = null;
                layoutInfo = null;
                backgroundDrawable = null;
                layoutStyle = null;
                colorFromResource3 = 0;
                colorFromResource = 0;
                z2 = false;
                colorFromResource2 = 0;
                iSafeUnbox = 0;
                zIsLandscape = false;
                multiselectPanelHeight = 0;
                j13 = 98;
                multiselectPanelTextSize = 0;
                multiselectPanelHorizontalMargin = 0;
                multiselectPanelButtonTextMarginStart = 0;
                multiselectPanelButtonImageSize = 0;
                z10 = false;
            }
            long j20 = j10 & j13;
            if (j20 != 0) {
                LiveData<Boolean> uninstallButtonEnabled = multiSelectPanel != null ? multiSelectPanel.getUninstallButtonEnabled() : null;
                updateLiveDataRegistration(1, uninstallButtonEnabled);
                zSafeUnbox2 = ViewDataBinding.safeUnbox(uninstallButtonEnabled != null ? uninstallButtonEnabled.getValue() : null);
                if (j20 != 0) {
                    j10 |= zSafeUnbox2 ? 268435456L : QuickStepContract.SYSUI_STATE_DEVICE_DREAMING;
                }
                f15 = zSafeUnbox2 ? 1.0f : 0.4f;
            } else {
                f15 = 0.0f;
                zSafeUnbox2 = false;
            }
            if ((j10 & 100) != 0) {
                LiveData<String> uninstallButtonName = multiSelectPanel != null ? multiSelectPanel.getUninstallButtonName() : null;
                updateLiveDataRegistration(2, uninstallButtonName);
                if (uninstallButtonName != null) {
                    value = uninstallButtonName.getValue();
                }
                j14 = j10 & 104;
                if (j14 != 0) {
                    if (multiSelectPanel != null) {
                        removeButtonEnabled = multiSelectPanel.getRemoveButtonEnabled();
                    } else {
                        removeButtonEnabled = null;
                    }
                    updateLiveDataRegistration(3, removeButtonEnabled);
                    if (removeButtonEnabled != null) {
                        value3 = removeButtonEnabled.getValue();
                    } else {
                        value3 = null;
                    }
                    zSafeUnbox3 = ViewDataBinding.safeUnbox(value3);
                    if (j14 != 0) {
                        if (zSafeUnbox3) {
                            j15 = QuickStepContract.SYSUI_STATE_FREEFORM_ACTIVE_IN_DESKTOP_MODE;
                        } else {
                            j15 = QuickStepContract.SYSUI_STATE_VOICE_INTERACTION_WINDOW_SHOWING;
                        }
                        j10 |= j15;
                    }
                    if (zSafeUnbox3) {
                        f16 = 1.0f;
                    }
                } else {
                    value = value;
                    f14 = f14;
                    f16 = 0.0f;
                    zSafeUnbox3 = false;
                }
                if ((j10 & 112) != 0) {
                    if (multiSelectPanel != null) {
                        multiSelectPanelProgress = multiSelectPanel.getMultiSelectPanelProgress();
                    } else {
                        multiSelectPanelProgress = null;
                    }
                    updateLiveDataRegistration(4, multiSelectPanelProgress);
                    if (multiSelectPanelProgress != null) {
                        value2 = multiSelectPanelProgress.getValue();
                    } else {
                        value2 = null;
                    }
                    fSafeUnbox = ViewDataBinding.safeUnbox(value2);
                }
                f11 = f16;
                drawable = backgroundDrawable;
                i10 = multiselectPanelTextSize;
                f13 = f15;
                str = value;
                f10 = f14;
                z9 = zSafeUnbox3;
                drawable2 = drawableE3;
                i6 = multiselectPanelHeight;
                i13 = multiselectPanelHorizontalMargin;
                i14 = colorFromResource3;
                f12 = fSafeUnbox;
                i11 = multiselectPanelButtonTextMarginStart;
                z3 = zSafeUnbox2;
                drawable3 = drawableE2;
                i12 = multiselectPanelButtonImageSize;
                i15 = iSafeUnbox;
                r15 = z10;
            } else {
                zSafeUnbox2 = zSafeUnbox2;
                f15 = f15;
            }
            value = null;
            j14 = j10 & 104;
            if (j14 != 0) {
                if (multiSelectPanel != null) {
                    removeButtonEnabled = multiSelectPanel.getRemoveButtonEnabled();
                } else {
                    removeButtonEnabled = null;
                }
                updateLiveDataRegistration(3, removeButtonEnabled);
                if (removeButtonEnabled != null) {
                    value3 = removeButtonEnabled.getValue();
                } else {
                    value3 = null;
                }
                zSafeUnbox3 = ViewDataBinding.safeUnbox(value3);
                if (j14 != 0) {
                    if (zSafeUnbox3) {
                        j15 = QuickStepContract.SYSUI_STATE_FREEFORM_ACTIVE_IN_DESKTOP_MODE;
                    } else {
                        j15 = QuickStepContract.SYSUI_STATE_VOICE_INTERACTION_WINDOW_SHOWING;
                    }
                    j10 |= j15;
                }
                if (zSafeUnbox3) {
                    f16 = 1.0f;
                }
            } else {
                value = value;
                f14 = f14;
                f16 = 0.0f;
                zSafeUnbox3 = false;
            }
            if ((j10 & 112) != 0) {
                if (multiSelectPanel != null) {
                    multiSelectPanelProgress = multiSelectPanel.getMultiSelectPanelProgress();
                } else {
                    multiSelectPanelProgress = null;
                }
                updateLiveDataRegistration(4, multiSelectPanelProgress);
                if (multiSelectPanelProgress != null) {
                    value2 = multiSelectPanelProgress.getValue();
                } else {
                    value2 = null;
                }
                fSafeUnbox = ViewDataBinding.safeUnbox(value2);
            }
            f11 = f16;
            drawable = backgroundDrawable;
            i10 = multiselectPanelTextSize;
            f13 = f15;
            str = value;
            f10 = f14;
            z9 = zSafeUnbox3;
            drawable2 = drawableE3;
            i6 = multiselectPanelHeight;
            i13 = multiselectPanelHorizontalMargin;
            i14 = colorFromResource3;
            f12 = fSafeUnbox;
            i11 = multiselectPanelButtonTextMarginStart;
            z3 = zSafeUnbox2;
            drawable3 = drawableE2;
            i12 = multiselectPanelButtonImageSize;
            i15 = iSafeUnbox;
            r15 = z10;
        } else {
            f10 = 0.0f;
            f11 = 0.0f;
            f12 = 0.0f;
            f13 = 0.0f;
            drawable = null;
            drawableE = null;
            layoutInfo = null;
            str = null;
            layoutStyle = null;
            drawable2 = null;
            drawable3 = null;
            i6 = 0;
            i10 = 0;
            i11 = 0;
            zSafeUnbox = false;
            colorFromResource = 0;
            z2 = false;
            colorFromResource2 = 0;
            i12 = 0;
            i13 = 0;
            r15 = 0;
            z3 = false;
            z9 = false;
            zIsLandscape = false;
            i14 = 0;
            i15 = 0;
        }
        long j21 = j10 & QuickStepContract.SYSUI_STATE_DIALOG_SHOWING;
        if (j21 != 0) {
            i16 = colorFromResource2;
            Insets insets = layoutStyle != null ? layoutStyle.getInsets() : null;
            i17 = insets != null ? insets.top : 0;
            if ((j10 & 98304) != 0) {
                if (layoutInfo != null) {
                    multiselectPanelTopMargin = layoutInfo.getMultiselectPanelTopMargin();
                } else {
                    multiselectPanelTopMargin = 0;
                }
                if (j21 != 0) {
                    i18 = multiselectPanelTopMargin + i17;
                } else {
                    i18 = 0;
                }
            } else {
                i18 = 0;
                multiselectPanelTopMargin = 0;
            }
            j11 = j10 & 96;
            if (j11 != 0) {
                if (!zIsLandscape) {
                    multiselectPanelTopMargin = i18;
                }
                i19 = multiselectPanelTopMargin;
            } else {
                i19 = 0;
            }
            j12 = j10;
            if ((j10 & 97) != 0) {
                BindingAdapters.setMultiselectBtnContentDescription(this.multiSelectCreateFolder, zSafeUnbox);
                BindingAdapters.setMultiselectBtnTouchListener(this.multiSelectCreateFolderButton, zSafeUnbox);
                if (ViewDataBinding.getBuildSdkInt() >= 11) {
                    this.multiSelectCreateFolderButton.setAlpha(f10);
                }
            }
            if (j11 != 0) {
                float f17 = i10;
                TextViewBindingAdapter.setTextSize(this.multiSelectCreateFolder, f17);
                BindingAdapters.setMultiselectBtnShadowLayer(this.multiSelectCreateFolder, z2);
                BindingAdapters.setLayoutMarginStart(this.multiSelectCreateFolder, i11);
                this.multiSelectCreateFolder.setTextColor(colorFromResource);
                this.multiSelectCreateFolderButton.setOrientation(r15);
                ImageViewBindingAdapter.setImageDrawable(this.multiSelectCreateFolderImageview, drawableE);
                BindingAdapters.setLayoutHeight(this.multiSelectCreateFolderImageview, i12);
                BindingAdapters.setLayoutWidth(this.multiSelectCreateFolderImageview, i12);
                BindingAdapters.setLayoutHeight(this.multiSelectPanel, i6);
                BindingAdapters.setLayoutMarginLeft(this.multiSelectPanel, i13);
                BindingAdapters.setLayoutMarginRight(this.multiSelectPanel, i13);
                BindingAdapters.setLayoutMarginTop(this.multiSelectPanel, i19);
                ViewBindingAdapter.setBackground(this.multiSelectPanelLayout, drawable);
                TextViewBindingAdapter.setTextSize(this.multiSelectRemoveShortcut, f17);
                BindingAdapters.setMultiselectBtnShadowLayer(this.multiSelectRemoveShortcut, z2);
                BindingAdapters.setLayoutMarginStart(this.multiSelectRemoveShortcut, i11);
                this.multiSelectRemoveShortcut.setTextColor(i16);
                this.multiSelectRemoveShortcutButton.setOrientation(r15);
                this.multiSelectRemoveShortcutButton.setVisibility(i15);
                ImageViewBindingAdapter.setImageDrawable(this.multiSelectRemoveShortcutImageview, drawable3);
                BindingAdapters.setLayoutHeight(this.multiSelectRemoveShortcutImageview, i12);
                BindingAdapters.setLayoutWidth(this.multiSelectRemoveShortcutImageview, i12);
                TextViewBindingAdapter.setTextSize(this.multiSelectUninstall, f17);
                BindingAdapters.setMultiselectBtnShadowLayer(this.multiSelectUninstall, z2);
                BindingAdapters.setLayoutMarginStart(this.multiSelectUninstall, i11);
                this.multiSelectUninstall.setTextColor(i14);
                this.multiSelectUninstallButton.setOrientation(r15);
                ImageViewBindingAdapter.setImageDrawable(this.multiSelectUninstallImageview, drawable2);
                BindingAdapters.setLayoutHeight(this.multiSelectUninstallImageview, i12);
                BindingAdapters.setLayoutWidth(this.multiSelectUninstallImageview, i12);
            }
            if ((j12 & 64) != 0) {
                this.multiSelectCreateFolderButton.setOnClickListener(this.mCallback3);
                this.multiSelectRemoveShortcutButton.setOnClickListener(this.mCallback2);
                this.multiSelectUninstallButton.setOnClickListener(this.mCallback1);
            }
            if ((j12 & 112) != 0 && ViewDataBinding.getBuildSdkInt() >= 11) {
                this.multiSelectPanel.setAlpha(f12);
            }
            if ((j12 & 104) != 0) {
                BindingAdapters.setMultiselectBtnContentDescription(this.multiSelectRemoveShortcut, z9);
                if (ViewDataBinding.getBuildSdkInt() >= 11) {
                    this.multiSelectRemoveShortcutButton.setAlpha(f11);
                }
            }
            if ((j12 & 100) != 0) {
                TextViewBindingAdapter.setText(this.multiSelectUninstall, str);
            }
            if ((j12 & 98) != 0) {
                boolean z11 = z3;
                BindingAdapters.setMultiselectBtnContentDescription(this.multiSelectUninstall, z11);
                BindingAdapters.setMultiselectBtnTouchListener(this.multiSelectUninstallButton, z11);
                if (ViewDataBinding.getBuildSdkInt() >= 11) {
                    this.multiSelectUninstallButton.setAlpha(f13);
                }
            }
        }
        i16 = colorFromResource2;
        if ((j10 & 98304) != 0) {
            if (layoutInfo != null) {
                multiselectPanelTopMargin = layoutInfo.getMultiselectPanelTopMargin();
            } else {
                multiselectPanelTopMargin = 0;
            }
            if (j21 != 0) {
                i18 = multiselectPanelTopMargin + i17;
            } else {
                i18 = 0;
            }
        } else {
            i18 = 0;
            multiselectPanelTopMargin = 0;
        }
        j11 = j10 & 96;
        if (j11 != 0) {
            if (!zIsLandscape) {
                multiselectPanelTopMargin = i18;
            }
            i19 = multiselectPanelTopMargin;
        } else {
            i19 = 0;
        }
        j12 = j10;
        if ((j10 & 97) != 0) {
            BindingAdapters.setMultiselectBtnContentDescription(this.multiSelectCreateFolder, zSafeUnbox);
            BindingAdapters.setMultiselectBtnTouchListener(this.multiSelectCreateFolderButton, zSafeUnbox);
            if (ViewDataBinding.getBuildSdkInt() >= 11) {
                this.multiSelectCreateFolderButton.setAlpha(f10);
            }
        }
        if (j11 != 0) {
            float f18 = i10;
            TextViewBindingAdapter.setTextSize(this.multiSelectCreateFolder, f18);
            BindingAdapters.setMultiselectBtnShadowLayer(this.multiSelectCreateFolder, z2);
            BindingAdapters.setLayoutMarginStart(this.multiSelectCreateFolder, i11);
            this.multiSelectCreateFolder.setTextColor(colorFromResource);
            this.multiSelectCreateFolderButton.setOrientation(r15);
            ImageViewBindingAdapter.setImageDrawable(this.multiSelectCreateFolderImageview, drawableE);
            BindingAdapters.setLayoutHeight(this.multiSelectCreateFolderImageview, i12);
            BindingAdapters.setLayoutWidth(this.multiSelectCreateFolderImageview, i12);
            BindingAdapters.setLayoutHeight(this.multiSelectPanel, i6);
            BindingAdapters.setLayoutMarginLeft(this.multiSelectPanel, i13);
            BindingAdapters.setLayoutMarginRight(this.multiSelectPanel, i13);
            BindingAdapters.setLayoutMarginTop(this.multiSelectPanel, i19);
            ViewBindingAdapter.setBackground(this.multiSelectPanelLayout, drawable);
            TextViewBindingAdapter.setTextSize(this.multiSelectRemoveShortcut, f18);
            BindingAdapters.setMultiselectBtnShadowLayer(this.multiSelectRemoveShortcut, z2);
            BindingAdapters.setLayoutMarginStart(this.multiSelectRemoveShortcut, i11);
            this.multiSelectRemoveShortcut.setTextColor(i16);
            this.multiSelectRemoveShortcutButton.setOrientation(r15);
            this.multiSelectRemoveShortcutButton.setVisibility(i15);
            ImageViewBindingAdapter.setImageDrawable(this.multiSelectRemoveShortcutImageview, drawable3);
            BindingAdapters.setLayoutHeight(this.multiSelectRemoveShortcutImageview, i12);
            BindingAdapters.setLayoutWidth(this.multiSelectRemoveShortcutImageview, i12);
            TextViewBindingAdapter.setTextSize(this.multiSelectUninstall, f18);
            BindingAdapters.setMultiselectBtnShadowLayer(this.multiSelectUninstall, z2);
            BindingAdapters.setLayoutMarginStart(this.multiSelectUninstall, i11);
            this.multiSelectUninstall.setTextColor(i14);
            this.multiSelectUninstallButton.setOrientation(r15);
            ImageViewBindingAdapter.setImageDrawable(this.multiSelectUninstallImageview, drawable2);
            BindingAdapters.setLayoutHeight(this.multiSelectUninstallImageview, i12);
            BindingAdapters.setLayoutWidth(this.multiSelectUninstallImageview, i12);
        }
        if ((j12 & 64) != 0) {
            this.multiSelectCreateFolderButton.setOnClickListener(this.mCallback3);
            this.multiSelectRemoveShortcutButton.setOnClickListener(this.mCallback2);
            this.multiSelectUninstallButton.setOnClickListener(this.mCallback1);
        }
        if ((j12 & 112) != 0) {
            this.multiSelectPanel.setAlpha(f12);
        }
        if ((j12 & 104) != 0) {
            BindingAdapters.setMultiselectBtnContentDescription(this.multiSelectRemoveShortcut, z9);
            if (ViewDataBinding.getBuildSdkInt() >= 11) {
                this.multiSelectRemoveShortcutButton.setAlpha(f11);
            }
        }
        if ((j12 & 100) != 0) {
            TextViewBindingAdapter.setText(this.multiSelectUninstall, str);
        }
        if ((j12 & 98) != 0) {
            boolean z12 = z3;
            BindingAdapters.setMultiselectBtnContentDescription(this.multiSelectUninstall, z12);
            BindingAdapters.setMultiselectBtnTouchListener(this.multiSelectUninstallButton, z12);
            if (ViewDataBinding.getBuildSdkInt() >= 11) {
                this.multiSelectUninstallButton.setAlpha(f13);
            }
        }
    }

    @Override // androidx.databinding.ViewDataBinding
    public boolean hasPendingBindings() {
        synchronized (this) {
            return this.mDirtyFlags != 0;
        }
    }

    @Override // androidx.databinding.ViewDataBinding
    public void invalidateAll() {
        synchronized (this) {
            this.mDirtyFlags = 64L;
        }
        requestRebind();
    }

    @Override // androidx.databinding.ViewDataBinding
    public boolean onFieldChange(int i6, Object obj, int i10) {
        if (i6 == 0) {
            return onChangeVmCreateFolderButtonEnabled((LiveData) obj, i10);
        }
        if (i6 == 1) {
            return onChangeVmUninstallButtonEnabled((LiveData) obj, i10);
        }
        if (i6 == 2) {
            return onChangeVmUninstallButtonName((LiveData) obj, i10);
        }
        if (i6 == 3) {
            return onChangeVmRemoveButtonEnabled((LiveData) obj, i10);
        }
        if (i6 != 4) {
            return false;
        }
        return onChangeVmMultiSelectPanelProgress((LiveData) obj, i10);
    }

    @Override // androidx.databinding.ViewDataBinding
    public boolean setVariable(int i6, Object obj) {
        if (BR.f6489vm != i6) {
            return false;
        }
        setVm((MultiSelectPanel) obj);
        return true;
    }

    @Override // com.honeyspace.ui.common.databinding.MultiSelectPanelBinding
    public void setVm(MultiSelectPanel multiSelectPanel) {
        this.mVm = multiSelectPanel;
        synchronized (this) {
            this.mDirtyFlags |= 32;
        }
        notifyPropertyChanged(BR.f6489vm);
        super.requestRebind();
    }

    private MultiSelectPanelBindingImpl(DataBindingComponent dataBindingComponent, View view, Object[] objArr) {
        super(dataBindingComponent, view, 5, (TextView) objArr[10], (LinearLayout) objArr[8], (ImageView) objArr[9], (FrameLayout) objArr[0], (LinearLayout) objArr[1], (TextView) objArr[7], (LinearLayout) objArr[5], (ImageView) objArr[6], (TextView) objArr[4], (LinearLayout) objArr[2], (ImageView) objArr[3]);
        this.mDirtyFlags = -1L;
        this.multiSelectCreateFolder.setTag(null);
        this.multiSelectCreateFolderButton.setTag(null);
        this.multiSelectCreateFolderImageview.setTag(null);
        this.multiSelectPanel.setTag(null);
        this.multiSelectPanelLayout.setTag(null);
        this.multiSelectRemoveShortcut.setTag(null);
        this.multiSelectRemoveShortcutButton.setTag(null);
        this.multiSelectRemoveShortcutImageview.setTag(null);
        this.multiSelectUninstall.setTag(null);
        this.multiSelectUninstallButton.setTag(null);
        this.multiSelectUninstallImageview.setTag(null);
        setRootTag(view);
        this.mCallback2 = new OnClickListener(this, 2);
        this.mCallback1 = new OnClickListener(this, 1);
        this.mCallback3 = new OnClickListener(this, 3);
        invalidateAll();
    }
}
