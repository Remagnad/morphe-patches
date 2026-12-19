package bb;

import android.graphics.drawable.Drawable;
import android.util.SparseIntArray;
import android.view.View;
import androidx.databinding.DataBindingComponent;
import androidx.databinding.ViewDataBinding;
import androidx.databinding.adapters.TextViewBindingAdapter;
import androidx.lifecycle.MutableLiveData;
import com.android.systemui.shared.system.QuickStepContract;
import com.honeyspace.sdk.source.BadgeType;
import com.honeyspace.sdk.source.entity.FolderItem;
import com.honeyspace.sdk.source.entity.IconStyle;
import com.honeyspace.sdk.source.entity.MultiSelectMode;
import com.honeyspace.ui.common.iconview.FolderIconView;

/* JADX INFO: loaded from: classes2.dex */
public final class h extends g {

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public long f3690i;

    public h(DataBindingComponent dataBindingComponent, View view) {
        super(dataBindingComponent, view, (FolderIconView) ViewDataBinding.mapBindings(dataBindingComponent, view, 1, (ViewDataBinding.IncludedLayouts) null, (SparseIntArray) null)[0]);
        this.f3690i = -1L;
        this.f3688e.setTag(null);
        setRootTag(view);
        invalidateAll();
    }

    @Override // bb.g
    public final void c(FolderItem folderItem) {
        this.f3689h = folderItem;
        synchronized (this) {
            this.f3690i |= 512;
        }
        notifyPropertyChanged(25);
        super.requestRebind();
    }

    /* JADX WARN: Code duplicated, block: B:16:0x003e  */
    /* JADX WARN: Code duplicated, block: B:25:0x005c  */
    /* JADX WARN: Code duplicated, block: B:34:0x0078  */
    /* JADX WARN: Code duplicated, block: B:59:0x00c6  */
    /* JADX WARN: Code duplicated, block: B:68:0x00e2  */
    /* JADX WARN: Code duplicated, block: B:84:0x0110 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:85:0x0112  */
    /* JADX WARN: Code duplicated, block: B:86:0x0117  */
    /* JADX WARN: Code duplicated, block: B:89:0x011e  */
    /* JADX WARN: Code duplicated, block: B:90:0x0125  */
    /* JADX WARN: Code duplicated, block: B:92:0x012b  */
    @Override // androidx.databinding.ViewDataBinding
    public final void executeBindings() {
        long j10;
        boolean zSafeUnbox;
        BadgeType badgeType;
        int i6;
        CharSequence charSequence;
        Drawable drawable;
        IconStyle value;
        x0.h hVar;
        String string;
        MultiSelectMode multiSelectMode;
        int id2;
        x0.h value2;
        BadgeType value3;
        Drawable value4;
        int iSafeUnbox;
        MultiSelectMode value5;
        CharSequence value6;
        MutableLiveData<Boolean> showMinusButton;
        Boolean value7;
        synchronized (this) {
            j10 = this.f3690i;
            this.f3690i = 0L;
        }
        FolderItem folderItem = this.f3689h;
        if ((1791 & j10) != 0) {
            if ((j10 & 1537) == 0) {
                value2 = null;
            } else {
                MutableLiveData<x0.h> supplier = folderItem != null ? folderItem.getSupplier() : null;
                updateLiveDataRegistration(0, supplier);
                if (supplier != null) {
                    value2 = supplier.getValue();
                } else {
                    value2 = null;
                }
            }
            if ((j10 & 1538) == 0) {
                value3 = null;
            } else {
                MutableLiveData<BadgeType> badgeType2 = folderItem != null ? folderItem.getBadgeType() : null;
                updateLiveDataRegistration(1, badgeType2);
                if (badgeType2 != null) {
                    value3 = badgeType2.getValue();
                } else {
                    value3 = null;
                }
            }
            if ((j10 & 1540) == 0) {
                value4 = null;
            } else {
                MutableLiveData<Drawable> icon = folderItem != null ? folderItem.getIcon() : null;
                updateLiveDataRegistration(2, icon);
                if (icon != null) {
                    value4 = icon.getValue();
                } else {
                    value4 = null;
                }
            }
            id2 = ((j10 & 1536) == 0 || folderItem == null) ? 0 : folderItem.getId();
            if ((j10 & 1544) != 0) {
                MutableLiveData<Integer> badgeCount = folderItem != null ? folderItem.getBadgeCount() : null;
                updateLiveDataRegistration(3, badgeCount);
                iSafeUnbox = ViewDataBinding.safeUnbox(badgeCount != null ? badgeCount.getValue() : null);
            } else {
                iSafeUnbox = 0;
            }
            if ((j10 & 1552) == 0) {
                value5 = null;
            } else {
                MutableLiveData<MultiSelectMode> multiSelectMode2 = folderItem != null ? folderItem.getMultiSelectMode() : null;
                updateLiveDataRegistration(4, multiSelectMode2);
                if (multiSelectMode2 != null) {
                    value5 = multiSelectMode2.getValue();
                } else {
                    value5 = null;
                }
            }
            if ((j10 & 1568) == 0) {
                value = null;
            } else {
                MutableLiveData<IconStyle> style = folderItem != null ? folderItem.getStyle() : null;
                updateLiveDataRegistration(5, style);
                if (style != null) {
                    value = style.getValue();
                } else {
                    value = null;
                }
            }
            if ((j10 & 1600) != 0) {
                MutableLiveData<CharSequence> label = folderItem != null ? folderItem.getLabel() : null;
                updateLiveDataRegistration(6, label);
                value6 = label != null ? label.getValue() : null;
                string = value6 != null ? value6.toString() : null;
                if ((j10 & 1664) != 0) {
                    if (folderItem != null) {
                        showMinusButton = folderItem.getShowMinusButton();
                    } else {
                        showMinusButton = null;
                    }
                    updateLiveDataRegistration(7, showMinusButton);
                    if (showMinusButton != null) {
                        value7 = showMinusButton.getValue();
                    } else {
                        value7 = null;
                    }
                    zSafeUnbox = ViewDataBinding.safeUnbox(value7);
                } else {
                    zSafeUnbox = false;
                }
                CharSequence charSequence2 = value6;
                hVar = value2;
                badgeType = value3;
                i6 = iSafeUnbox;
                multiSelectMode = value5;
                drawable = value4;
                charSequence = charSequence2;
            } else {
                value6 = null;
            }
            if ((j10 & 1664) != 0) {
                if (folderItem != null) {
                    showMinusButton = folderItem.getShowMinusButton();
                } else {
                    showMinusButton = null;
                }
                updateLiveDataRegistration(7, showMinusButton);
                if (showMinusButton != null) {
                    value7 = showMinusButton.getValue();
                } else {
                    value7 = null;
                }
                zSafeUnbox = ViewDataBinding.safeUnbox(value7);
            } else {
                zSafeUnbox = false;
            }
            CharSequence charSequence3 = value6;
            hVar = value2;
            badgeType = value3;
            i6 = iSafeUnbox;
            multiSelectMode = value5;
            drawable = value4;
            charSequence = charSequence3;
        } else {
            zSafeUnbox = false;
            badgeType = null;
            i6 = 0;
            charSequence = null;
            drawable = null;
            value = null;
            hVar = null;
            string = null;
            multiSelectMode = null;
            id2 = 0;
        }
        if ((j10 & 1600) != 0) {
            TextViewBindingAdapter.setText(this.f3688e, charSequence);
            this.f3688e.setLabel(string);
        }
        if ((j10 & 1544) != 0) {
            this.f3688e.setBadgeCount(i6);
        }
        if ((j10 & 1538) != 0) {
            this.f3688e.setBadgeType(badgeType);
        }
        if ((1540 & j10) != 0) {
            this.f3688e.setIcon(drawable);
        }
        if ((1568 & j10) != 0) {
            this.f3688e.setIconStyle(value);
        }
        if ((1536 & j10) != 0) {
            this.f3688e.setItemId(id2);
        }
        if ((j10 & 1537) != 0) {
            this.f3688e.setIconSupplier(hVar);
        }
        if ((1552 & j10) != 0) {
            this.f3688e.setMultiSelectMode(multiSelectMode);
        }
        if ((j10 & 1664) != 0) {
            this.f3688e.setShowMinusButton(zSafeUnbox);
        }
    }

    @Override // androidx.databinding.ViewDataBinding
    public final boolean hasPendingBindings() {
        synchronized (this) {
            return this.f3690i != 0;
        }
    }

    @Override // androidx.databinding.ViewDataBinding
    public final void invalidateAll() {
        synchronized (this) {
            this.f3690i = QuickStepContract.SYSUI_STATE_SEARCH_DISABLED;
        }
        requestRebind();
    }

    @Override // androidx.databinding.ViewDataBinding
    public final boolean onFieldChange(int i6, Object obj, int i10) {
        switch (i6) {
            case 0:
                if (i10 != 0) {
                    return false;
                }
                synchronized (this) {
                    this.f3690i |= 1;
                    break;
                }
                return true;
            case 1:
                if (i10 != 0) {
                    return false;
                }
                synchronized (this) {
                    this.f3690i |= 2;
                    break;
                }
                return true;
            case 2:
                if (i10 != 0) {
                    return false;
                }
                synchronized (this) {
                    this.f3690i |= 4;
                    break;
                }
                return true;
            case 3:
                if (i10 != 0) {
                    return false;
                }
                synchronized (this) {
                    this.f3690i |= 8;
                    break;
                }
                return true;
            case 4:
                if (i10 != 0) {
                    return false;
                }
                synchronized (this) {
                    this.f3690i |= 16;
                    break;
                }
                return true;
            case 5:
                if (i10 != 0) {
                    return false;
                }
                synchronized (this) {
                    this.f3690i |= 32;
                    break;
                }
                return true;
            case 6:
                if (i10 != 0) {
                    return false;
                }
                synchronized (this) {
                    this.f3690i |= 64;
                    break;
                }
                return true;
            case 7:
                if (i10 != 0) {
                    return false;
                }
                synchronized (this) {
                    this.f3690i |= 128;
                    break;
                }
                return true;
            default:
                return false;
        }
    }

    @Override // androidx.databinding.ViewDataBinding
    public final boolean setVariable(int i6, Object obj) {
        if (15 == i6) {
        } else {
            if (25 != i6) {
                return false;
            }
            c((FolderItem) obj);
        }
        return true;
    }
}
