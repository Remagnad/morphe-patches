package zd;

import androidx.databinding.Observable;
import androidx.lifecycle.MutableLiveData;
import com.honeyspace.ui.honeypots.taskbar.viewmodel.TaskbarViewModel;

/* JADX INFO: loaded from: classes2.dex */
public final class l extends Observable.OnPropertyChangedCallback {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ TaskbarViewModel f26370a;

    public l(TaskbarViewModel taskbarViewModel) {
        this.f26370a = taskbarViewModel;
    }

    @Override // androidx.databinding.Observable.OnPropertyChangedCallback
    public final void onPropertyChanged(Observable observable, int i6) {
        Integer numValueOf;
        TaskbarViewModel taskbarViewModel = this.f26370a;
        TaskbarViewModel.a(taskbarViewModel);
        MutableLiveData mutableLiveData = taskbarViewModel.f7263t;
        Integer num = (Integer) taskbarViewModel.f7265v.get();
        if (num != null) {
            int iIntValue = num.intValue();
            Object obj = taskbarViewModel.f7266x.get();
            gi.k.j(obj);
            numValueOf = Integer.valueOf(((Number) obj).intValue() + iIntValue);
        } else {
            numValueOf = null;
        }
        mutableLiveData.setValue(numValueOf);
    }
}
