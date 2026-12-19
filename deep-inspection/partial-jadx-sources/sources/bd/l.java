package bd;

import android.util.SparseIntArray;
import android.view.View;
import android.widget.FrameLayout;
import android.widget.Switch;
import androidx.appcompat.widget.AppCompatTextView;
import androidx.databinding.DataBindingComponent;
import androidx.databinding.ViewDataBinding;
import androidx.databinding.adapters.CompoundButtonBindingAdapter;
import androidx.lifecycle.MutableLiveData;
import com.google.android.material.datepicker.s;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.sdk.database.HoneyDataSource;
import com.honeyspace.sdk.database.entity.ItemData;
import com.honeyspace.ui.honeypots.stackedwidget.viewmodel.StackedWidgetViewModel;
import com.sec.android.app.launcher.R;

/* JADX INFO: loaded from: classes2.dex */
public final class l extends k implements ed.c {

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public static final SparseIntArray f3788n;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final s f3789k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final s f3790l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public long f3791m;

    static {
        SparseIntArray sparseIntArray = new SparseIntArray();
        f3788n = sparseIntArray;
        sparseIntArray.put(R.id.stacked_widget_switch_title, 3);
    }

    /* JADX WARN: Illegal instructions before constructor call */
    public l(DataBindingComponent dataBindingComponent, View view) {
        Object[] objArrMapBindings = ViewDataBinding.mapBindings(dataBindingComponent, view, 4, (ViewDataBinding.IncludedLayouts) null, f3788n);
        FrameLayout frameLayout = (FrameLayout) objArrMapBindings[0];
        Switch r10 = (Switch) objArrMapBindings[2];
        AppCompatTextView appCompatTextView = (AppCompatTextView) objArrMapBindings[1];
        super(dataBindingComponent, view, frameLayout, r10, appCompatTextView);
        this.f3791m = -1L;
        this.f3784e.setTag(null);
        this.f3785h.setTag(null);
        this.f3786i.setTag(null);
        setRootTag(view);
        this.f3789k = new s(2, 4, this);
        this.f3790l = new s(1, 4, this);
        invalidateAll();
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference fix 'apply assigned field type' failed
    java.lang.UnsupportedOperationException: ArgType.getObject(), call class: class jadx.core.dex.instructions.args.ArgType$PrimitiveArg
    	at jadx.core.dex.instructions.args.ArgType.getObject(ArgType.java:596)
    	at jadx.core.dex.attributes.nodes.ClassTypeVarsAttr.getTypeVarsMapFor(ClassTypeVarsAttr.java:35)
    	at jadx.core.dex.nodes.utils.TypeUtils.replaceClassGenerics(TypeUtils.java:177)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.insertExplicitUseCast(FixTypesVisitor.java:397)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.tryFieldTypeWithNewCasts(FixTypesVisitor.java:359)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.applyFieldType(FixTypesVisitor.java:309)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.visit(FixTypesVisitor.java:94)
     */
    @Override // ed.c
    public final void _internalCallbackOnClick(int i6, View view) {
        if (i6 == 1) {
            StackedWidgetViewModel stackedWidgetViewModel = this.f3787j;
            if (!(stackedWidgetViewModel != null) || gi.k.d(stackedWidgetViewModel.f7134j0.getValue(), Boolean.FALSE)) {
                return;
            }
            MutableLiveData mutableLiveData = stackedWidgetViewModel.U;
            Boolean bool = (Boolean) mutableLiveData.getValue();
            if (bool != null) {
                LogTagBuildersKt.info(stackedWidgetViewModel, "updateStackedWidgetOption() isChecked: " + (!bool.booleanValue()));
                cd.g gVar = stackedWidgetViewModel.f7146s;
                if (gVar != null) {
                    gVar.f4549e = !bool.booleanValue();
                }
                int i10 = !bool.booleanValue() ? 1 : 0;
                int i11 = stackedWidgetViewModel.f7145r;
                HoneyDataSource honeyDataSource = ((ad.e) stackedWidgetViewModel.f7129h).f403e;
                ItemData honeyData = honeyDataSource.getHoneyData(i11);
                if (honeyData != null) {
                    honeyData.setOptions(i10);
                    honeyDataSource.updateItem(honeyData);
                }
                mutableLiveData.setValue(Boolean.valueOf(!bool.booleanValue()));
                return;
            }
            return;
        }
        if (i6 != 2) {
            return;
        }
        StackedWidgetViewModel stackedWidgetViewModel2 = this.f3787j;
        if (stackedWidgetViewModel2 != null) {
            stackedWidgetViewModel2.getClass();
            if (!(view instanceof Switch) || gi.k.d(stackedWidgetViewModel2.f7134j0.getValue(), Boolean.FALSE)) {
                return;
            }
            Switch r10 = (Switch) view;
            LogTagBuildersKt.info(stackedWidgetViewModel2, "updateStackedWidgetOption() isChecked: " + r10.isChecked());
            cd.g gVar2 = stackedWidgetViewModel2.f7146s;
            if (gVar2 != null) {
                gVar2.f4549e = r10.isChecked();
            }
            boolean zIsChecked = r10.isChecked();
            int i12 = stackedWidgetViewModel2.f7145r;
            HoneyDataSource honeyDataSource2 = ((ad.e) stackedWidgetViewModel2.f7129h).f403e;
            ItemData honeyData2 = honeyDataSource2.getHoneyData(i12);
            if (honeyData2 != null) {
                honeyData2.setOptions(zIsChecked ? 1 : 0);
                honeyDataSource2.updateItem(honeyData2);
            }
            stackedWidgetViewModel2.U.setValue(Boolean.valueOf(r10.isChecked()));
        }
    }

    @Override // bd.k
    public final void c(StackedWidgetViewModel stackedWidgetViewModel) {
        this.f3787j = stackedWidgetViewModel;
        synchronized (this) {
            this.f3791m |= 16;
        }
        notifyPropertyChanged(67);
        super.requestRebind();
    }

    /* JADX WARN: Code duplicated, block: B:60:0x00bd  */
    /* JADX WARN: Multi-variable type inference failed */
    @Override // androidx.databinding.ViewDataBinding
    public final void executeBindings() {
        long j10;
        float f10;
        int i6;
        boolean zSafeUnbox;
        boolean z2;
        boolean zSafeUnbox2;
        synchronized (this) {
            j10 = this.f3791m;
            this.f3791m = 0L;
        }
        StackedWidgetViewModel stackedWidgetViewModel = this.f3787j;
        float f11 = 0.0f;
        if ((63 & j10) != 0) {
            if ((j10 & 49) != 0) {
                MutableLiveData mutableLiveData = stackedWidgetViewModel != null ? stackedWidgetViewModel.f7136k0 : null;
                updateLiveDataRegistration(0, mutableLiveData);
                zSafeUnbox2 = ViewDataBinding.safeUnbox(mutableLiveData != null ? (Boolean) mutableLiveData.getValue() : null);
            } else {
                zSafeUnbox2 = false;
            }
            long j11 = j10 & 50;
            if (j11 != 0) {
                MutableLiveData mutableLiveData2 = stackedWidgetViewModel != null ? stackedWidgetViewModel.f7136k0 : null;
                updateLiveDataRegistration(1, mutableLiveData2);
                boolean zSafeUnbox3 = ViewDataBinding.safeUnbox(mutableLiveData2 != null ? (Boolean) mutableLiveData2.getValue() : null);
                if (j11 != 0) {
                    j10 |= zSafeUnbox3 ? 128L : 64L;
                }
                f11 = zSafeUnbox3 ? 1.0f : 0.4f;
            }
            if ((j10 & 52) != 0) {
                MutableLiveData mutableLiveData3 = stackedWidgetViewModel != null ? stackedWidgetViewModel.V : null;
                updateLiveDataRegistration(2, mutableLiveData3);
                zSafeUnbox = ViewDataBinding.safeUnbox(mutableLiveData3 != null ? (Boolean) mutableLiveData3.getValue() : null);
            } else {
                zSafeUnbox = false;
            }
            if ((j10 & 56) == 0) {
                z2 = zSafeUnbox2;
                f10 = f11;
                i6 = 0;
            } else {
                MutableLiveData mutableLiveData4 = stackedWidgetViewModel != null ? stackedWidgetViewModel.f7149v : null;
                updateLiveDataRegistration(3, mutableLiveData4);
                cd.c cVar = mutableLiveData4 != null ? (cd.c) mutableLiveData4.getValue() : null;
                if (cVar != null) {
                    i6 = cVar.f4521c;
                    z2 = zSafeUnbox2;
                    f10 = f11;
                } else {
                    z2 = zSafeUnbox2;
                    f10 = f11;
                    i6 = 0;
                }
            }
        } else {
            f10 = 0.0f;
            i6 = 0;
            zSafeUnbox = false;
            z2 = false;
        }
        if ((50 & j10) != 0 && ViewDataBinding.getBuildSdkInt() >= 11) {
            this.f3784e.setAlpha(f10);
        }
        if ((32 & j10) != 0) {
            this.f3784e.setOnClickListener(this.f3790l);
            this.f3785h.setOnClickListener(this.f3789k);
        }
        if ((49 & j10) != 0) {
            this.f3785h.setEnabled(z2);
        }
        if ((52 & j10) != 0) {
            CompoundButtonBindingAdapter.setChecked(this.f3785h, zSafeUnbox);
        }
        if ((j10 & 56) != 0) {
            this.f3786i.setMaxLines(i6);
        }
    }

    @Override // androidx.databinding.ViewDataBinding
    public final boolean hasPendingBindings() {
        synchronized (this) {
            return this.f3791m != 0;
        }
    }

    @Override // androidx.databinding.ViewDataBinding
    public final void invalidateAll() {
        synchronized (this) {
            this.f3791m = 32L;
        }
        requestRebind();
    }

    @Override // androidx.databinding.ViewDataBinding
    public final boolean onFieldChange(int i6, Object obj, int i10) {
        if (i6 == 0) {
            if (i10 != 0) {
                return false;
            }
            synchronized (this) {
                this.f3791m |= 1;
            }
            return true;
        }
        if (i6 == 1) {
            if (i10 != 0) {
                return false;
            }
            synchronized (this) {
                this.f3791m |= 2;
            }
            return true;
        }
        if (i6 == 2) {
            if (i10 != 0) {
                return false;
            }
            synchronized (this) {
                this.f3791m |= 4;
            }
            return true;
        }
        if (i6 != 3) {
            return false;
        }
        if (i10 != 0) {
            return false;
        }
        synchronized (this) {
            this.f3791m |= 8;
        }
        return true;
    }

    @Override // androidx.databinding.ViewDataBinding
    public final boolean setVariable(int i6, Object obj) {
        if (67 != i6) {
            return false;
        }
        c((StackedWidgetViewModel) obj);
        return true;
    }
}
