package androidx.appcompat.widget;

import android.content.Context;
import android.graphics.drawable.Drawable;
import android.view.KeyEvent;
import android.view.MotionEvent;
import android.widget.HeaderViewListAdapter;
import android.widget.ListAdapter;
import androidx.appcompat.view.menu.ListMenuItemView;

/* JADX INFO: loaded from: classes.dex */
public final class b2 extends l1 {

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public final int f976s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public final int f977t;

    /* JADX INFO: renamed from: u, reason: collision with root package name */
    public z1 f978u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public k.n f979v;

    public b2(Context context, boolean z2) {
        super(context, z2);
        if (1 == a2.a(context.getResources().getConfiguration())) {
            this.f976s = 21;
            this.f977t = 22;
        } else {
            this.f976s = 22;
            this.f977t = 21;
        }
    }

    @Override // androidx.appcompat.widget.l1, android.view.View
    public final boolean onHoverEvent(MotionEvent motionEvent) {
        k.i iVar;
        int headersCount;
        int iPointToPosition;
        int i6;
        if (this.f978u != null) {
            ListAdapter adapter = getAdapter();
            if (adapter instanceof HeaderViewListAdapter) {
                HeaderViewListAdapter headerViewListAdapter = (HeaderViewListAdapter) adapter;
                headersCount = headerViewListAdapter.getHeadersCount();
                iVar = (k.i) headerViewListAdapter.getWrappedAdapter();
            } else {
                iVar = (k.i) adapter;
                headersCount = 0;
            }
            k.n item = (motionEvent.getAction() == 10 || (iPointToPosition = pointToPosition((int) motionEvent.getX(), (int) motionEvent.getY())) == -1 || (i6 = iPointToPosition - headersCount) < 0 || i6 >= iVar.getCount()) ? null : iVar.getItem(i6);
            k.n nVar = this.f979v;
            if (nVar != item) {
                k.l lVar = iVar.f15911e;
                if (nVar != null) {
                    this.f978u.m(lVar, nVar);
                }
                this.f979v = item;
                if (item != null) {
                    this.f978u.l(lVar, item);
                }
            }
        }
        return super.onHoverEvent(motionEvent);
    }

    @Override // android.widget.ListView, android.widget.AbsListView, android.view.View, android.view.KeyEvent.Callback
    public final boolean onKeyDown(int i6, KeyEvent keyEvent) {
        ListMenuItemView listMenuItemView = (ListMenuItemView) getSelectedView();
        if (listMenuItemView != null && i6 == this.f976s) {
            if (listMenuItemView.isEnabled() && listMenuItemView.getItemData().hasSubMenu()) {
                performItemClick(listMenuItemView, getSelectedItemPosition(), getSelectedItemId());
            }
            return true;
        }
        if (listMenuItemView == null || i6 != this.f977t) {
            return super.onKeyDown(i6, keyEvent);
        }
        setSelection(-1);
        ListAdapter adapter = getAdapter();
        (adapter instanceof HeaderViewListAdapter ? (k.i) ((HeaderViewListAdapter) adapter).getWrappedAdapter() : (k.i) adapter).f15911e.c(false);
        return true;
    }

    public void setHoverListener(z1 z1Var) {
        this.f978u = z1Var;
    }

    @Override // androidx.appcompat.widget.l1, android.widget.AbsListView
    public /* bridge */ /* synthetic */ void setSelector(Drawable drawable) {
        super.setSelector(drawable);
    }
}
