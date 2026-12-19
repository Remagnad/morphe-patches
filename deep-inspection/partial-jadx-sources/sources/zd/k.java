package zd;

import androidx.databinding.Observable;
import androidx.lifecycle.MutableLiveData;
import com.honeyspace.ui.honeypots.taskbar.viewmodel.TaskbarViewModel;

/* JADX INFO: loaded from: classes2.dex */
public final class k extends Observable.OnPropertyChangedCallback {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ TaskbarViewModel f26369a;

    public k(TaskbarViewModel taskbarViewModel) {
        this.f26369a = taskbarViewModel;
    }

    @Override // androidx.databinding.Observable.OnPropertyChangedCallback
    public final void onPropertyChanged(Observable observable, int i6) {
        Integer numValueOf;
        TaskbarViewModel taskbarViewModel = this.f26369a;
        TaskbarViewModel.a(taskbarViewModel);
        MutableLiveData mutableLiveData = taskbarViewModel.f7263t;
        Integer num = (Integer) taskbarViewModel.f7265v.get();
        if (num != null) {
            int iIntValue = num.intValue();
            Object obj = taskbarViewModel.w.get();
            gi.k.j(obj);
            numValueOf = Integer.valueOf(((Number) obj).intValue() + iIntValue);
        } else {
            numValueOf = null;
        }
        mutableLiveData.setValue(numValueOf);
    }
}
