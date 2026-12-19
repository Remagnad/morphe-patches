package d9;

import androidx.databinding.InverseBindingListener;
import androidx.databinding.ViewDataBinding;
import androidx.databinding.adapters.TextViewBindingAdapter;
import androidx.lifecycle.MutableLiveData;
import com.honeyspace.search.ui.honeypot.presentation.input.InputViewModel;
import com.honeyspace.ui.honeypots.widgetlist.viewmodel.WidgetListViewModel;
import kotlinx.coroutines.flow.MutableStateFlow;

/* JADX INFO: loaded from: classes.dex */
public final class j0 implements InverseBindingListener {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f8476a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ ViewDataBinding f8477b;

    public /* synthetic */ j0(ViewDataBinding viewDataBinding, int i6) {
        this.f8476a = i6;
        this.f8477b = viewDataBinding;
    }

    @Override // androidx.databinding.InverseBindingListener
    public final void onChange() {
        int i6 = this.f8476a;
        ViewDataBinding viewDataBinding = this.f8477b;
        switch (i6) {
            case 0:
                k0 k0Var = (k0) viewDataBinding;
                String textString = TextViewBindingAdapter.getTextString(k0Var.f8466h);
                InputViewModel inputViewModel = k0Var.f8470l;
                if (inputViewModel != null) {
                    MutableStateFlow mutableStateFlow = inputViewModel.f6353o;
                    if (mutableStateFlow != null) {
                        mutableStateFlow.setValue(textString);
                    }
                }
                break;
            default:
                ef.j0 j0Var = (ef.j0) viewDataBinding;
                String textString2 = TextViewBindingAdapter.getTextString(j0Var.f9774i);
                WidgetListViewModel widgetListViewModel = j0Var.f9776k;
                if (widgetListViewModel != null) {
                    MutableLiveData mutableLiveData = widgetListViewModel.f7443y;
                    if (mutableLiveData != null) {
                        mutableLiveData.setValue(textString2);
                    }
                }
                break;
        }
    }
}
