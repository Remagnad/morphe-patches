package com.honeyspace.ui.common.databinding;

import android.service.notification.StatusBarNotification;
import android.util.SparseIntArray;
import android.view.View;
import android.widget.TextView;
import androidx.databinding.DataBindingComponent;
import androidx.databinding.ViewDataBinding;
import com.honeyspace.ui.common.BR;
import com.honeyspace.ui.common.R;
import com.honeyspace.ui.common.quickoption.NotificationView;

/* JADX INFO: loaded from: classes2.dex */
public class QuickoptionNotificationBindingImpl extends QuickoptionNotificationBinding {
    private static final ViewDataBinding.IncludedLayouts sIncludes = null;
    private static final SparseIntArray sViewsWithIds;
    private long mDirtyFlags;
    private final NotificationView mboundView0;

    static {
        SparseIntArray sparseIntArray = new SparseIntArray();
        sViewsWithIds = sparseIntArray;
        sparseIntArray.put(R.id.icon, 1);
        sparseIntArray.put(R.id.title, 2);
        sparseIntArray.put(R.id.content, 3);
    }

    public QuickoptionNotificationBindingImpl(DataBindingComponent dataBindingComponent, View view) {
        this(dataBindingComponent, view, ViewDataBinding.mapBindings(dataBindingComponent, view, 4, sIncludes, sViewsWithIds));
    }

    @Override // androidx.databinding.ViewDataBinding
    public void executeBindings() {
        synchronized (this) {
            this.mDirtyFlags = 0L;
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
            this.mDirtyFlags = 2L;
        }
        requestRebind();
    }

    @Override // androidx.databinding.ViewDataBinding
    public boolean onFieldChange(int i6, Object obj, int i10) {
        return false;
    }

    @Override // com.honeyspace.ui.common.databinding.QuickoptionNotificationBinding
    public void setNotification(StatusBarNotification statusBarNotification) {
        this.mNotification = statusBarNotification;
    }

    @Override // androidx.databinding.ViewDataBinding
    public boolean setVariable(int i6, Object obj) {
        if (BR.notification != i6) {
            return false;
        }
        setNotification((StatusBarNotification) obj);
        return true;
    }

    private QuickoptionNotificationBindingImpl(DataBindingComponent dataBindingComponent, View view, Object[] objArr) {
        super(dataBindingComponent, view, 0, (TextView) objArr[3], (View) objArr[1], (TextView) objArr[2]);
        this.mDirtyFlags = -1L;
        NotificationView notificationView = (NotificationView) objArr[0];
        this.mboundView0 = notificationView;
        notificationView.setTag(null);
        setRootTag(view);
        invalidateAll();
    }
}
