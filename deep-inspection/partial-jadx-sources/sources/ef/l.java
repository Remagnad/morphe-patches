package ef;

import android.graphics.drawable.Drawable;
import android.os.LocaleList;
import android.util.SparseIntArray;
import android.view.View;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.TextView;
import androidx.databinding.DataBindingComponent;
import androidx.databinding.ViewDataBinding;
import androidx.databinding.adapters.TextViewBindingAdapter;
import androidx.databinding.adapters.ViewBindingAdapter;
import com.android.systemui.shared.system.QuickStepContract;
import com.honeyspace.ui.common.BindingAdapters;
import com.honeyspace.ui.common.widget.BaseData;
import com.honeyspace.ui.common.widget.WidgetData;
import com.honeyspace.ui.honeypots.widgetlist.presentation.ListExpandCell;
import com.honeyspace.ui.honeypots.widgetlist.presentation.ListExpandCellPreview;
import com.honeyspace.ui.honeypots.widgetlist.viewmodel.WidgetExpandViewModel;
import com.honeyspace.ui.honeypots.widgetlist.viewmodel.WidgetListViewModel;
import com.sec.android.app.launcher.R;
import java.util.Locale;

/* JADX INFO: loaded from: classes2.dex */
public final class l extends k {

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public static final SparseIntArray f9792s;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public final LinearLayout f9793q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public long f9794r;

    static {
        SparseIntArray sparseIntArray = new SparseIntArray();
        f9792s = sparseIntArray;
        sparseIntArray.put(R.id.expand_cell_preview, 6);
    }

    /* JADX WARN: Illegal instructions before constructor call */
    public l(DataBindingComponent dataBindingComponent, View view) {
        Object[] objArrMapBindings = ViewDataBinding.mapBindings(dataBindingComponent, view, 7, (ViewDataBinding.IncludedLayouts) null, f9792s);
        super(dataBindingComponent, view, (ListExpandCell) objArrMapBindings[0], (TextView) objArrMapBindings[5], (ImageView) objArrMapBindings[2], (TextView) objArrMapBindings[3], (ListExpandCellPreview) objArrMapBindings[6], (TextView) objArrMapBindings[4]);
        this.f9794r = -1L;
        this.f9783e.setTag(null);
        this.f9784h.setTag(null);
        this.f9785i.setTag(null);
        this.f9786j.setTag(null);
        this.f9788l.setTag(null);
        LinearLayout linearLayout = (LinearLayout) objArrMapBindings[1];
        this.f9793q = linearLayout;
        linearLayout.setTag(null);
        setRootTag(view);
        invalidateAll();
    }

    @Override // ef.k
    public final void d(BaseData baseData) {
        this.f9789m = baseData;
        synchronized (this) {
            this.f9794r |= 1;
        }
        notifyPropertyChanged(17);
        super.requestRebind();
    }

    @Override // ef.k
    public final void e(WidgetExpandViewModel widgetExpandViewModel) {
        this.f9791o = widgetExpandViewModel;
        synchronized (this) {
            this.f9794r |= 4;
        }
        notifyPropertyChanged(21);
        super.requestRebind();
    }

    /* JADX WARN: Code duplicated, block: B:108:0x0201  */
    /* JADX WARN: Code duplicated, block: B:111:0x0212 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:112:0x0214  */
    /* JADX WARN: Code duplicated, block: B:113:0x0217  */
    /* JADX WARN: Code duplicated, block: B:115:0x021b  */
    /* JADX WARN: Code duplicated, block: B:116:0x021e  */
    /* JADX WARN: Code duplicated, block: B:121:0x022c  */
    /* JADX WARN: Code duplicated, block: B:126:0x0239  */
    /* JADX WARN: Code duplicated, block: B:130:0x0242 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:131:0x0244  */
    /* JADX WARN: Code duplicated, block: B:132:0x0246  */
    /* JADX WARN: Code duplicated, block: B:135:0x024d  */
    /* JADX WARN: Code duplicated, block: B:138:0x026e  */
    /* JADX WARN: Code duplicated, block: B:140:0x029d  */
    /* JADX WARN: Code duplicated, block: B:142:0x02a4  */
    /* JADX WARN: Code duplicated, block: B:149:? A[RETURN, SYNTHETIC] */
    @Override // androidx.databinding.ViewDataBinding
    public final void executeBindings() {
        long j10;
        boolean z2;
        int i6;
        int i10;
        CharSequence span;
        CharSequence charSequence;
        CharSequence charSequence2;
        int i11;
        int i12;
        int i13;
        int colorFromResource;
        ff.a aVar;
        ff.d dVar;
        int i14;
        ff.d dVar2;
        int i15;
        int i16;
        ff.a aVar2;
        int i17;
        int i18;
        long j11;
        String str;
        int i19;
        int i20;
        long j12;
        ff.d dVar3;
        ff.a aVar3;
        boolean zD;
        ff.d dVar4;
        long j13;
        long j14;
        int i21;
        CharSequence label;
        CharSequence description;
        Drawable drawable;
        synchronized (this) {
            j10 = this.f9794r;
            this.f9794r = 0L;
        }
        BaseData baseData = this.f9789m;
        WidgetListViewModel widgetListViewModel = this.f9790n;
        WidgetExpandViewModel widgetExpandViewModel = this.f9791o;
        boolean z3 = true;
        String strK = null;
        if ((15 & j10) != 0) {
            long j15 = j10 & 9;
            if (j15 != 0) {
                if (baseData != null) {
                    label = baseData.getLabel();
                    drawable = baseData.getDrawable();
                    description = baseData.getDescription();
                } else {
                    label = null;
                    drawable = null;
                    description = null;
                }
                boolean z9 = drawable != null;
                boolean z10 = description == null;
                if (j15 != 0) {
                    j10 |= z9 ? 32L : 16L;
                }
                if ((j10 & 9) != 0) {
                    j10 |= z10 ? QuickStepContract.SYSUI_STATE_ALLOW_GESTURE_IGNORING_BAR_VISIBILITY : QuickStepContract.SYSUI_STATE_ONE_HANDED_ACTIVE;
                }
                i6 = 8;
                i21 = z9 ? 0 : 8;
                if (!z10) {
                    i6 = 0;
                }
            } else {
                i6 = 0;
                i21 = 0;
                label = null;
                description = null;
            }
            span = ((13 & j10) == 0 || baseData == null) ? null : baseData.getSpan();
            if ((j10 & 11) != 0) {
                z2 = baseData instanceof WidgetData;
                if ((j10 & 9) != 0) {
                    j10 |= z2 ? 128L : 64L;
                }
                if ((j10 & 11) != 0) {
                    j10 = z2 ? j10 | QuickStepContract.SYSUI_STATE_ASSIST_GESTURE_CONSTRAINED : j10 | 4096;
                }
                if ((j10 & 9) != 0) {
                    i10 = z2 ? 1 : 2;
                }
                charSequence = label;
                i11 = i21;
                charSequence2 = description;
            } else {
                z2 = false;
            }
            i10 = 0;
            charSequence = label;
            i11 = i21;
            charSequence2 = description;
        } else {
            z2 = false;
            i6 = 0;
            i10 = 0;
            span = null;
            charSequence = null;
            charSequence2 = null;
            i11 = 0;
        }
        long j16 = j10 & 10;
        if (j16 != 0) {
            if (widgetListViewModel != null) {
                zD = widgetListViewModel.d();
                dVar4 = widgetListViewModel.F;
            } else {
                zD = false;
                dVar4 = null;
            }
            if (j16 != 0) {
                if (zD) {
                    j13 = j10 | 512 | QuickStepContract.SYSUI_STATE_QUICK_SETTINGS_EXPANDED;
                    j14 = QuickStepContract.SYSUI_STATE_DIALOG_SHOWING;
                } else {
                    j13 = j10 | 256 | QuickStepContract.SYSUI_STATE_SEARCH_DISABLED;
                    j14 = QuickStepContract.SYSUI_STATE_BUBBLES_EXPANDED;
                }
                j10 = j13 | j14;
            }
            colorFromResource = zD ? ViewDataBinding.getColorFromResource(this.f9788l, R.color.widget_cell_span_color) : 0;
            int colorFromResource2 = zD ? ViewDataBinding.getColorFromResource(this.f9784h, R.color.widget_cell_description_color) : 0;
            int colorFromResource3 = ViewDataBinding.getColorFromResource(this.f9786j, zD ? R.color.widget_cell_label_color : R.color.list_theme_color);
            ff.a aVar4 = dVar4 != null ? dVar4.f11223i : null;
            if (aVar4 != null) {
                i14 = aVar4.f11200q;
                i15 = colorFromResource;
                i16 = colorFromResource2;
                aVar2 = aVar4;
                i18 = aVar4.f11201r;
                ff.d dVar5 = dVar4;
                i17 = colorFromResource3;
                j10 = j10;
                dVar2 = dVar5;
            } else {
                i13 = colorFromResource2;
                dVar = dVar4;
                aVar = aVar4;
                i12 = colorFromResource3;
                j10 = j10;
            }
            j11 = j10 & 13;
            if (j11 != 0 || widgetExpandViewModel == null) {
                i17 = i17;
            } else {
                gi.k.m(span, "span");
                Locale locale = LocaleList.getDefault().get(0);
                gi.k.l(locale, "getDefault().get(0)");
                if (!locale.getLanguage().equals("ar")) {
                    Locale locale2 = LocaleList.getDefault().get(0);
                    gi.k.l(locale2, "getDefault().get(0)");
                    if (!locale2.getLanguage().equals("fa")) {
                        z3 = false;
                    }
                }
                strK = z3 ? com.honeyspace.ui.common.parser.a.k(widgetExpandViewModel.e(tm.a.u(span.charAt(2))), "x", widgetExpandViewModel.e(tm.a.u(span.charAt(0)))) : com.honeyspace.ui.common.parser.a.k(widgetExpandViewModel.e(tm.a.u(span.charAt(0))), "x", widgetExpandViewModel.e(tm.a.u(span.charAt(2))));
            }
            str = strK;
            if ((12288 & j10) != 0) {
                if (widgetListViewModel != null) {
                    dVar3 = widgetListViewModel.F;
                } else {
                    dVar3 = dVar2;
                }
                if (dVar3 != null) {
                    aVar3 = dVar3.f11223i;
                } else {
                    aVar3 = aVar2;
                }
                if ((QuickStepContract.SYSUI_STATE_ASSIST_GESTURE_CONSTRAINED & j10) != 0 || aVar3 == null) {
                    i19 = 0;
                } else {
                    i19 = aVar3.f11197n;
                }
                if ((4096 & j10) == 0 && aVar3 != null) {
                    i20 = aVar3.f11198o;
                }
                j12 = 11 & j10;
                if (j12 != 0) {
                    i20 = 0;
                } else if (z2) {
                    i20 = i19;
                }
                if ((j10 & 9) != 0) {
                    TextViewBindingAdapter.setText(this.f9784h, charSequence2);
                    this.f9784h.setVisibility(i6);
                    this.f9785i.setVisibility(i11);
                    this.f9786j.setMaxLines(i10);
                    TextViewBindingAdapter.setText(this.f9786j, charSequence);
                }
                if ((j10 & 10) != 0) {
                    zn.a.Z(i16, this.f9784h);
                    zn.a.Z(i17, this.f9786j);
                    zn.a.Z(i15, this.f9788l);
                    float f10 = i18;
                    ViewBindingAdapter.setPaddingTop(this.f9793q, f10);
                    ViewBindingAdapter.setPaddingBottom(this.f9793q, f10);
                    float f11 = i14;
                    ViewBindingAdapter.setPaddingStart(this.f9793q, f11);
                    ViewBindingAdapter.setPaddingEnd(this.f9793q, f11);
                }
                if (j12 != 0) {
                    BindingAdapters.setLayoutMarginTop(this.f9786j, i20);
                }
                if (j11 != 0) {
                    TextViewBindingAdapter.setText(this.f9788l, str);
                }
            }
            i19 = 0;
            i20 = 0;
            j12 = 11 & j10;
            if (j12 != 0) {
                i20 = 0;
            } else if (z2) {
                i20 = i19;
            }
            if ((j10 & 9) != 0) {
                TextViewBindingAdapter.setText(this.f9784h, charSequence2);
                this.f9784h.setVisibility(i6);
                this.f9785i.setVisibility(i11);
                this.f9786j.setMaxLines(i10);
                TextViewBindingAdapter.setText(this.f9786j, charSequence);
            }
            if ((j10 & 10) != 0) {
                zn.a.Z(i16, this.f9784h);
                zn.a.Z(i17, this.f9786j);
                zn.a.Z(i15, this.f9788l);
                float f12 = i18;
                ViewBindingAdapter.setPaddingTop(this.f9793q, f12);
                ViewBindingAdapter.setPaddingBottom(this.f9793q, f12);
                float f13 = i14;
                ViewBindingAdapter.setPaddingStart(this.f9793q, f13);
                ViewBindingAdapter.setPaddingEnd(this.f9793q, f13);
            }
            if (j12 != 0) {
                BindingAdapters.setLayoutMarginTop(this.f9786j, i20);
            }
            if (j11 != 0) {
                TextViewBindingAdapter.setText(this.f9788l, str);
            }
        }
        i12 = 0;
        i13 = 0;
        colorFromResource = 0;
        aVar = null;
        dVar = null;
        i14 = 0;
        dVar2 = dVar;
        i15 = colorFromResource;
        i16 = i13;
        aVar2 = aVar;
        i17 = i12;
        i18 = 0;
        j11 = j10 & 13;
        if (j11 != 0) {
            i17 = i17;
        } else {
            i17 = i17;
        }
        str = strK;
        if ((12288 & j10) != 0) {
            if (widgetListViewModel != null) {
                dVar3 = widgetListViewModel.F;
            } else {
                dVar3 = dVar2;
            }
            if (dVar3 != null) {
                aVar3 = dVar3.f11223i;
            } else {
                aVar3 = aVar2;
            }
            if ((QuickStepContract.SYSUI_STATE_ASSIST_GESTURE_CONSTRAINED & j10) != 0) {
                i19 = 0;
            } else {
                i19 = 0;
            }
            if ((4096 & j10) == 0) {
            }
            j12 = 11 & j10;
            if (j12 != 0) {
                i20 = 0;
            } else if (z2) {
                i20 = i19;
            }
            if ((j10 & 9) != 0) {
                TextViewBindingAdapter.setText(this.f9784h, charSequence2);
                this.f9784h.setVisibility(i6);
                this.f9785i.setVisibility(i11);
                this.f9786j.setMaxLines(i10);
                TextViewBindingAdapter.setText(this.f9786j, charSequence);
            }
            if ((j10 & 10) != 0) {
                zn.a.Z(i16, this.f9784h);
                zn.a.Z(i17, this.f9786j);
                zn.a.Z(i15, this.f9788l);
                float f14 = i18;
                ViewBindingAdapter.setPaddingTop(this.f9793q, f14);
                ViewBindingAdapter.setPaddingBottom(this.f9793q, f14);
                float f15 = i14;
                ViewBindingAdapter.setPaddingStart(this.f9793q, f15);
                ViewBindingAdapter.setPaddingEnd(this.f9793q, f15);
            }
            if (j12 != 0) {
                BindingAdapters.setLayoutMarginTop(this.f9786j, i20);
            }
            if (j11 != 0) {
                TextViewBindingAdapter.setText(this.f9788l, str);
            }
        }
        i19 = 0;
        i20 = 0;
        j12 = 11 & j10;
        if (j12 != 0) {
            i20 = 0;
        } else if (z2) {
            i20 = i19;
        }
        if ((j10 & 9) != 0) {
            TextViewBindingAdapter.setText(this.f9784h, charSequence2);
            this.f9784h.setVisibility(i6);
            this.f9785i.setVisibility(i11);
            this.f9786j.setMaxLines(i10);
            TextViewBindingAdapter.setText(this.f9786j, charSequence);
        }
        if ((j10 & 10) != 0) {
            zn.a.Z(i16, this.f9784h);
            zn.a.Z(i17, this.f9786j);
            zn.a.Z(i15, this.f9788l);
            float f16 = i18;
            ViewBindingAdapter.setPaddingTop(this.f9793q, f16);
            ViewBindingAdapter.setPaddingBottom(this.f9793q, f16);
            float f17 = i14;
            ViewBindingAdapter.setPaddingStart(this.f9793q, f17);
            ViewBindingAdapter.setPaddingEnd(this.f9793q, f17);
        }
        if (j12 != 0) {
            BindingAdapters.setLayoutMarginTop(this.f9786j, i20);
        }
        if (j11 != 0) {
            TextViewBindingAdapter.setText(this.f9788l, str);
        }
    }

    @Override // ef.k
    public final void f(WidgetListViewModel widgetListViewModel) {
        this.f9790n = widgetListViewModel;
        synchronized (this) {
            this.f9794r |= 2;
        }
        notifyPropertyChanged(41);
        super.requestRebind();
    }

    @Override // androidx.databinding.ViewDataBinding
    public final boolean hasPendingBindings() {
        synchronized (this) {
            return this.f9794r != 0;
        }
    }

    @Override // androidx.databinding.ViewDataBinding
    public final void invalidateAll() {
        synchronized (this) {
            this.f9794r = 8L;
        }
        requestRebind();
    }

    @Override // androidx.databinding.ViewDataBinding
    public final boolean onFieldChange(int i6, Object obj, int i10) {
        return false;
    }

    @Override // androidx.databinding.ViewDataBinding
    public final boolean setVariable(int i6, Object obj) {
        if (17 == i6) {
            d((BaseData) obj);
        } else if (41 == i6) {
            f((WidgetListViewModel) obj);
        } else {
            if (21 != i6) {
                return false;
            }
            e((WidgetExpandViewModel) obj);
        }
        return true;
    }
}
