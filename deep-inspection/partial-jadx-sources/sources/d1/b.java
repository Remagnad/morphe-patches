package d1;

import android.content.Context;
import android.database.Cursor;
import android.support.v4.media.e;
import android.view.View;
import android.view.ViewGroup;
import android.widget.BaseAdapter;
import android.widget.Filter;
import android.widget.Filterable;
import androidx.appcompat.widget.c4;
import androidx.appcompat.widget.v1;

/* JADX INFO: loaded from: classes.dex */
public abstract class b extends BaseAdapter implements Filterable, c {

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public d f8267m;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public boolean f8262h = true;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public Cursor f8263i = null;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public boolean f8261e = false;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public int f8264j = -1;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public a f8265k = new a(this);

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public v1 f8266l = new v1(1, this);

    public b(Context context) {
    }

    public abstract void a(View view, Cursor cursor);

    public void b(Cursor cursor) {
        Cursor cursor2 = this.f8263i;
        if (cursor == cursor2) {
            cursor2 = null;
        } else {
            if (cursor2 != null) {
                a aVar = this.f8265k;
                if (aVar != null) {
                    cursor2.unregisterContentObserver(aVar);
                }
                v1 v1Var = this.f8266l;
                if (v1Var != null) {
                    cursor2.unregisterDataSetObserver(v1Var);
                }
            }
            this.f8263i = cursor;
            if (cursor != null) {
                a aVar2 = this.f8265k;
                if (aVar2 != null) {
                    cursor.registerContentObserver(aVar2);
                }
                v1 v1Var2 = this.f8266l;
                if (v1Var2 != null) {
                    cursor.registerDataSetObserver(v1Var2);
                }
                this.f8264j = cursor.getColumnIndexOrThrow("_id");
                this.f8261e = true;
                notifyDataSetChanged();
            } else {
                this.f8264j = -1;
                this.f8261e = false;
                notifyDataSetInvalidated();
            }
        }
        if (cursor2 != null) {
            cursor2.close();
        }
    }

    public abstract String c(Cursor cursor);

    public abstract View d(ViewGroup viewGroup);

    @Override // android.widget.Adapter
    public final int getCount() {
        Cursor cursor;
        if (!this.f8261e || (cursor = this.f8263i) == null) {
            return 0;
        }
        return cursor.getCount();
    }

    @Override // android.widget.BaseAdapter, android.widget.SpinnerAdapter
    public View getDropDownView(int i6, View view, ViewGroup viewGroup) {
        if (!this.f8261e) {
            return null;
        }
        this.f8263i.moveToPosition(i6);
        if (view == null) {
            c4 c4Var = (c4) this;
            view = c4Var.f1000p.inflate(c4Var.f999o, viewGroup, false);
        }
        a(view, this.f8263i);
        return view;
    }

    @Override // android.widget.Filterable
    public final Filter getFilter() {
        if (this.f8267m == null) {
            this.f8267m = new d(this);
        }
        return this.f8267m;
    }

    @Override // android.widget.Adapter
    public final Object getItem(int i6) {
        Cursor cursor;
        if (!this.f8261e || (cursor = this.f8263i) == null) {
            return null;
        }
        cursor.moveToPosition(i6);
        return this.f8263i;
    }

    @Override // android.widget.Adapter
    public final long getItemId(int i6) {
        Cursor cursor;
        if (this.f8261e && (cursor = this.f8263i) != null && cursor.moveToPosition(i6)) {
            return this.f8263i.getLong(this.f8264j);
        }
        return 0L;
    }

    @Override // android.widget.Adapter
    public View getView(int i6, View view, ViewGroup viewGroup) {
        if (!this.f8261e) {
            throw new IllegalStateException("this should only be called when the cursor is valid");
        }
        if (!this.f8263i.moveToPosition(i6)) {
            throw new IllegalStateException(e.l("couldn't move cursor to position ", i6));
        }
        if (view == null) {
            view = d(viewGroup);
        }
        a(view, this.f8263i);
        return view;
    }
}
