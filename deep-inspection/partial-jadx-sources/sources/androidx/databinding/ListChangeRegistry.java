package androidx.databinding;

import x0.e;

/* JADX INFO: loaded from: classes.dex */
public class ListChangeRegistry extends CallbackRegistry<ObservableList.OnListChangedCallback, ObservableList, ListChanges> {
    private static final int ALL = 0;
    private static final int CHANGED = 1;
    private static final int INSERTED = 2;
    private static final int MOVED = 3;
    private static final int REMOVED = 4;
    private static final e sListChanges = new e(10);
    private static final CallbackRegistry.NotifierCallback<ObservableList.OnListChangedCallback, ObservableList, ListChanges> NOTIFIER_CALLBACK = new CallbackRegistry.NotifierCallback<ObservableList.OnListChangedCallback, ObservableList, ListChanges>() { // from class: androidx.databinding.ListChangeRegistry.1
        @Override // androidx.databinding.CallbackRegistry.NotifierCallback
        public void onNotifyCallback(ObservableList.OnListChangedCallback onListChangedCallback, ObservableList observableList, int i6, ListChanges listChanges) {
            if (i6 == 1) {
                onListChangedCallback.onItemRangeChanged(observableList, listChanges.start, listChanges.count);
                return;
            }
            if (i6 == 2) {
                onListChangedCallback.onItemRangeInserted(observableList, listChanges.start, listChanges.count);
                return;
            }
            if (i6 == 3) {
                onListChangedCallback.onItemRangeMoved(observableList, listChanges.start, listChanges.to, listChanges.count);
            } else if (i6 != 4) {
                onListChangedCallback.onChanged(observableList);
            } else {
                onListChangedCallback.onItemRangeRemoved(observableList, listChanges.start, listChanges.count);
            }
        }
    };

    public static class ListChanges {
        public int count;
        public int start;
        public int to;
    }

    public ListChangeRegistry() {
        super(NOTIFIER_CALLBACK);
    }

    private static ListChanges acquire(int i6, int i10, int i11) {
        ListChanges listChanges = (ListChanges) sListChanges.a();
        if (listChanges == null) {
            listChanges = new ListChanges();
        }
        listChanges.start = i6;
        listChanges.to = i10;
        listChanges.count = i11;
        return listChanges;
    }

    public void notifyChanged(ObservableList observableList) {
        notifyCallbacks(observableList, 0, (ListChanges) null);
    }

    public void notifyInserted(ObservableList observableList, int i6, int i10) {
        notifyCallbacks(observableList, 2, acquire(i6, 0, i10));
    }

    public void notifyMoved(ObservableList observableList, int i6, int i10, int i11) {
        notifyCallbacks(observableList, 3, acquire(i6, i10, i11));
    }

    public void notifyRemoved(ObservableList observableList, int i6, int i10) {
        notifyCallbacks(observableList, 4, acquire(i6, 0, i10));
    }

    @Override // androidx.databinding.CallbackRegistry
    public synchronized void notifyCallbacks(ObservableList observableList, int i6, ListChanges listChanges) {
        super.notifyCallbacks(observableList, i6, listChanges);
        if (listChanges != null) {
            sListChanges.b(listChanges);
        }
    }

    public void notifyChanged(ObservableList observableList, int i6, int i10) {
        notifyCallbacks(observableList, 1, acquire(i6, 0, i10));
    }
}
