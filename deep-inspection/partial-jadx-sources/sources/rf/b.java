package rf;

import android.graphics.drawable.Drawable;
import android.util.SparseIntArray;
import android.view.View;
import androidx.databinding.DataBindingComponent;
import androidx.databinding.ViewDataBinding;
import androidx.lifecycle.MutableLiveData;
import com.android.systemui.shared.system.QuickStepContract;
import com.honeyspace.sdk.source.BadgeType;
import com.honeyspace.sdk.source.entity.IconItem;
import com.honeyspace.sdk.source.entity.IconState;
import com.honeyspace.sdk.source.entity.IconStyle;
import com.honeyspace.sdk.source.entity.MultiSelectMode;
import com.honeyspace.ui.common.iconview.IconView;
import x0.h;

/* JADX INFO: loaded from: classes2.dex */
public final class b extends a {

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public long f21676j;

    public b(DataBindingComponent dataBindingComponent, View view) {
        super(dataBindingComponent, view, (IconView) ViewDataBinding.mapBindings(dataBindingComponent, view, 1, (ViewDataBinding.IncludedLayouts) null, (SparseIntArray) null)[0]);
        this.f21676j = -1L;
        this.f21674e.setTag(null);
        setRootTag(view);
        invalidateAll();
    }

    @Override // rf.a
    public final void d(IconItem iconItem) {
        this.f21675h = iconItem;
        synchronized (this) {
            this.f21676j |= QuickStepContract.SYSUI_STATE_SEARCH_DISABLED;
        }
        notifyPropertyChanged(39);
        super.requestRebind();
    }

    /* JADX WARN: Code duplicated, block: B:112:0x0176  */
    /* JADX WARN: Code duplicated, block: B:16:0x0040  */
    /* JADX WARN: Code duplicated, block: B:28:0x0066  */
    /* JADX WARN: Code duplicated, block: B:37:0x0082  */
    /* JADX WARN: Code duplicated, block: B:49:0x00a6  */
    /* JADX WARN: Code duplicated, block: B:69:0x00e4  */
    /* JADX WARN: Code duplicated, block: B:78:0x0100  */
    /* JADX WARN: Code duplicated, block: B:87:0x011e  */
    @Override // androidx.databinding.ViewDataBinding
    public final void executeBindings() {
        long j10;
        int id2;
        String str;
        int i6;
        String string;
        Drawable value;
        boolean zSafeUnbox;
        IconStyle iconStyle;
        h hVar;
        BadgeType value2;
        IconState iconState;
        MultiSelectMode value3;
        IconStyle value4;
        String string2;
        h value5;
        IconState value6;
        int iSafeUnbox;
        synchronized (this) {
            j10 = this.f21676j;
            this.f21676j = 0L;
        }
        IconItem iconItem = this.f21675h;
        if ((4095 & j10) != 0) {
            if ((j10 & 3073) == 0) {
                value4 = null;
            } else {
                MutableLiveData<IconStyle> style = iconItem != null ? iconItem.getStyle() : null;
                updateLiveDataRegistration(0, style);
                if (style != null) {
                    value4 = style.getValue();
                } else {
                    value4 = null;
                }
            }
            if ((j10 & 3074) == 0) {
                string2 = null;
            } else {
                MutableLiveData<CharSequence> contrastWord = iconItem != null ? iconItem.getContrastWord() : null;
                updateLiveDataRegistration(1, contrastWord);
                CharSequence value7 = contrastWord != null ? contrastWord.getValue() : null;
                if (value7 != null) {
                    string2 = value7.toString();
                } else {
                    string2 = null;
                }
            }
            if ((j10 & 3076) == 0) {
                value3 = null;
            } else {
                MutableLiveData<MultiSelectMode> multiSelectMode = iconItem != null ? iconItem.getMultiSelectMode() : null;
                updateLiveDataRegistration(2, multiSelectMode);
                if (multiSelectMode != null) {
                    value3 = multiSelectMode.getValue();
                } else {
                    value3 = null;
                }
            }
            if ((j10 & 3080) == 0) {
                string = null;
            } else {
                MutableLiveData<CharSequence> label = iconItem != null ? iconItem.getLabel() : null;
                updateLiveDataRegistration(3, label);
                CharSequence value8 = label != null ? label.getValue() : null;
                if (value8 != null) {
                    string = value8.toString();
                } else {
                    string = null;
                }
            }
            if ((j10 & 3088) != 0) {
                MutableLiveData<Boolean> showMinusButton = iconItem != null ? iconItem.getShowMinusButton() : null;
                updateLiveDataRegistration(4, showMinusButton);
                zSafeUnbox = ViewDataBinding.safeUnbox(showMinusButton != null ? showMinusButton.getValue() : null);
            } else {
                zSafeUnbox = false;
            }
            if ((j10 & 3104) == 0) {
                value2 = null;
            } else {
                MutableLiveData<BadgeType> badgeType = iconItem != null ? iconItem.getBadgeType() : null;
                updateLiveDataRegistration(5, badgeType);
                if (badgeType != null) {
                    value2 = badgeType.getValue();
                } else {
                    value2 = null;
                }
            }
            if ((j10 & 3136) == 0) {
                value5 = null;
            } else {
                MutableLiveData<h> supplier = iconItem != null ? iconItem.getSupplier() : null;
                updateLiveDataRegistration(6, supplier);
                if (supplier != null) {
                    value5 = supplier.getValue();
                } else {
                    value5 = null;
                }
            }
            if ((j10 & 3200) == 0) {
                value6 = null;
            } else {
                MutableLiveData<IconState> iconState2 = iconItem != null ? iconItem.getIconState() : null;
                updateLiveDataRegistration(7, iconState2);
                if (iconState2 != null) {
                    value6 = iconState2.getValue();
                } else {
                    value6 = null;
                }
            }
            if ((j10 & 3328) != 0) {
                MutableLiveData<Integer> badgeCount = iconItem != null ? iconItem.getBadgeCount() : null;
                updateLiveDataRegistration(8, badgeCount);
                iSafeUnbox = ViewDataBinding.safeUnbox(badgeCount != null ? badgeCount.getValue() : null);
            } else {
                iSafeUnbox = 0;
            }
            id2 = ((j10 & 3072) == 0 || iconItem == null) ? 0 : iconItem.getId();
            if ((j10 & 3584) == 0) {
                value = null;
            } else {
                MutableLiveData<Drawable> icon = iconItem != null ? iconItem.getIcon() : null;
                updateLiveDataRegistration(9, icon);
                if (icon != null) {
                    value = icon.getValue();
                } else {
                    value = null;
                }
            }
            h hVar2 = value5;
            iconStyle = value4;
            str = string2;
            i6 = iSafeUnbox;
            iconState = value6;
            hVar = hVar2;
        } else {
            id2 = 0;
            str = null;
            i6 = 0;
            string = null;
            value = null;
            zSafeUnbox = false;
            iconStyle = null;
            hVar = null;
            value2 = null;
            iconState = null;
            value3 = null;
        }
        if ((j10 & 3080) != 0) {
            this.f21674e.setLabel(string);
        }
        if ((j10 & 3074) != 0) {
            this.f21674e.setContrastWord(str);
        }
        if ((j10 & 3584) != 0) {
            this.f21674e.setIcon(value);
        }
        if ((j10 & 3328) != 0) {
            this.f21674e.setBadgeCount(i6);
        }
        if ((3104 & j10) != 0) {
            this.f21674e.setBadgeType(value2);
        }
        if ((j10 & 3073) != 0) {
            this.f21674e.setIconStyle(iconStyle);
        }
        if ((3136 & j10) != 0) {
            this.f21674e.setIconSupplier(hVar);
        }
        if ((3200 & j10) != 0) {
            this.f21674e.setIconState(iconState);
        }
        if ((3072 & j10) != 0) {
            this.f21674e.setItemId(id2);
        }
        if ((j10 & 3076) != 0) {
            this.f21674e.setMultiSelectMode(value3);
        }
        if ((j10 & 3088) != 0) {
            this.f21674e.setShowMinusButton(zSafeUnbox);
        }
    }

    @Override // androidx.databinding.ViewDataBinding
    public final boolean hasPendingBindings() {
        synchronized (this) {
            return this.f21676j != 0;
        }
    }

    @Override // androidx.databinding.ViewDataBinding
    public final void invalidateAll() {
        synchronized (this) {
            this.f21676j = QuickStepContract.SYSUI_STATE_QUICK_SETTINGS_EXPANDED;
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
                    this.f21676j |= 1;
                    break;
                }
                return true;
            case 1:
                if (i10 != 0) {
                    return false;
                }
                synchronized (this) {
                    this.f21676j |= 2;
                    break;
                }
                return true;
            case 2:
                if (i10 != 0) {
                    return false;
                }
                synchronized (this) {
                    this.f21676j |= 4;
                    break;
                }
                return true;
            case 3:
                if (i10 != 0) {
                    return false;
                }
                synchronized (this) {
                    this.f21676j |= 8;
                    break;
                }
                return true;
            case 4:
                if (i10 != 0) {
                    return false;
                }
                synchronized (this) {
                    this.f21676j |= 16;
                    break;
                }
                return true;
            case 5:
                if (i10 != 0) {
                    return false;
                }
                synchronized (this) {
                    this.f21676j |= 32;
                    break;
                }
                return true;
            case 6:
                if (i10 != 0) {
                    return false;
                }
                synchronized (this) {
                    this.f21676j |= 64;
                    break;
                }
                return true;
            case 7:
                if (i10 != 0) {
                    return false;
                }
                synchronized (this) {
                    this.f21676j |= 128;
                    break;
                }
                return true;
            case 8:
                if (i10 != 0) {
                    return false;
                }
                synchronized (this) {
                    this.f21676j |= 256;
                    break;
                }
                return true;
            case 9:
                if (i10 != 0) {
                    return false;
                }
                synchronized (this) {
                    this.f21676j |= 512;
                    break;
                }
                return true;
            default:
                return false;
        }
    }

    @Override // androidx.databinding.ViewDataBinding
    public final boolean setVariable(int i6, Object obj) {
        if (39 != i6) {
            return false;
        }
        d((IconItem) obj);
        return true;
    }
}
