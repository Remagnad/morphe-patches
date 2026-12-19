package zd;

import androidx.databinding.Observable;
import androidx.databinding.ObservableField;
import androidx.lifecycle.MutableLiveData;
import com.honeyspace.ui.honeypots.taskbar.viewmodel.TaskbarViewModel;

/* JADX INFO: loaded from: classes2.dex */
public final class j extends Observable.OnPropertyChangedCallback {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ TaskbarViewModel f26368a;

    public j(TaskbarViewModel taskbarViewModel) {
        this.f26368a = taskbarViewModel;
    }

    /* JADX WARN: Code duplicated, block: B:10:0x005d  */
    @Override // androidx.databinding.Observable.OnPropertyChangedCallback
    public final void onPropertyChanged(Observable observable, int i6) {
        Integer numValueOf;
        TaskbarViewModel taskbarViewModel = this.f26368a;
        TaskbarViewModel.a(taskbarViewModel);
        MutableLiveData mutableLiveData = taskbarViewModel.f7263t;
        boolean zBooleanValue = taskbarViewModel.f7253j.isDockedTaskbar().getValue().booleanValue();
        ObservableField observableField = taskbarViewModel.f7265v;
        if (zBooleanValue) {
            Integer num = (Integer) observableField.get();
            if (num != null) {
                int iIntValue = num.intValue();
                Object obj = taskbarViewModel.f7266x.get();
                gi.k.j(obj);
                numValueOf = Integer.valueOf(((Number) obj).intValue() + iIntValue);
            } else {
                numValueOf = null;
            }
        } else {
            Integer num2 = (Integer) observableField.get();
            if (num2 != null) {
                int iIntValue2 = num2.intValue();
                Object obj2 = taskbarViewModel.w.get();
                gi.k.j(obj2);
                numValueOf = Integer.valueOf(((Number) obj2).intValue() + iIntValue2);
            } else {
                numValueOf = null;
            }
        }
        mutableLiveData.setValue(numValueOf);
    }
}
