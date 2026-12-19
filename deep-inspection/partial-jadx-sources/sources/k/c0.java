package k;

import android.content.ComponentName;
import android.content.Context;
import android.content.Intent;
import android.view.KeyEvent;
import android.view.Menu;
import android.view.MenuItem;
import android.view.SubMenu;

/* JADX INFO: loaded from: classes.dex */
public class c0 extends d implements Menu {

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final t0.a f15876d;

    public c0(Context context, t0.a aVar) {
        super(context);
        if (aVar == null) {
            throw new IllegalArgumentException("Wrapped Object can not be null.");
        }
        this.f15876d = aVar;
    }

    @Override // android.view.Menu
    public final MenuItem add(CharSequence charSequence) {
        return f(((l) this.f15876d).a(0, 0, 0, charSequence));
    }

    @Override // android.view.Menu
    public final int addIntentOptions(int i6, int i10, int i11, ComponentName componentName, Intent[] intentArr, Intent intent, int i12, MenuItem[] menuItemArr) {
        MenuItem[] menuItemArr2 = menuItemArr != null ? new MenuItem[menuItemArr.length] : null;
        int iAddIntentOptions = ((l) this.f15876d).addIntentOptions(i6, i10, i11, componentName, intentArr, intent, i12, menuItemArr2);
        if (menuItemArr2 != null) {
            int length = menuItemArr2.length;
            for (int i13 = 0; i13 < length; i13++) {
                menuItemArr[i13] = f(menuItemArr2[i13]);
            }
        }
        return iAddIntentOptions;
    }

    @Override // android.view.Menu
    public final SubMenu addSubMenu(CharSequence charSequence) {
        return ((l) this.f15876d).addSubMenu(0, 0, 0, charSequence);
    }

    @Override // android.view.Menu
    public final void clear() {
        androidx.collection.k kVar = (androidx.collection.k) this.f15878b;
        if (kVar != null) {
            kVar.clear();
        }
        androidx.collection.k kVar2 = (androidx.collection.k) this.f15879c;
        if (kVar2 != null) {
            kVar2.clear();
        }
        ((l) this.f15876d).clear();
    }

    @Override // android.view.Menu
    public final void close() {
        ((l) this.f15876d).c(true);
    }

    @Override // android.view.Menu
    public final MenuItem findItem(int i6) {
        return f(((l) this.f15876d).findItem(i6));
    }

    @Override // android.view.Menu
    public final MenuItem getItem(int i6) {
        return f(((l) this.f15876d).getItem(i6));
    }

    @Override // android.view.Menu
    public final boolean hasVisibleItems() {
        return ((l) this.f15876d).hasVisibleItems();
    }

    @Override // android.view.Menu
    public final boolean isShortcutKey(int i6, KeyEvent keyEvent) {
        return ((l) this.f15876d).isShortcutKey(i6, keyEvent);
    }

    @Override // android.view.Menu
    public final boolean performIdentifierAction(int i6, int i10) {
        return ((l) this.f15876d).performIdentifierAction(i6, i10);
    }

    @Override // android.view.Menu
    public final boolean performShortcut(int i6, KeyEvent keyEvent, int i10) {
        return ((l) this.f15876d).performShortcut(i6, keyEvent, i10);
    }

    @Override // android.view.Menu
    public final void removeGroup(int i6) {
        if (((androidx.collection.k) this.f15878b) != null) {
            int i10 = 0;
            while (i10 < ((androidx.collection.k) this.f15878b).size()) {
                if (((t0.b) ((androidx.collection.k) this.f15878b).keyAt(i10)).getGroupId() == i6) {
                    ((androidx.collection.k) this.f15878b).removeAt(i10);
                    i10--;
                }
                i10++;
            }
        }
        ((l) this.f15876d).removeGroup(i6);
    }

    @Override // android.view.Menu
    public final void removeItem(int i6) {
        if (((androidx.collection.k) this.f15878b) != null) {
            for (int i10 = 0; i10 < ((androidx.collection.k) this.f15878b).size(); i10++) {
                if (((t0.b) ((androidx.collection.k) this.f15878b).keyAt(i10)).getItemId() == i6) {
                    ((androidx.collection.k) this.f15878b).removeAt(i10);
                    break;
                }
            }
        }
        ((l) this.f15876d).removeItem(i6);
    }

    @Override // android.view.Menu
    public final void setGroupCheckable(int i6, boolean z2, boolean z3) {
        ((l) this.f15876d).setGroupCheckable(i6, z2, z3);
    }

    @Override // android.view.Menu
    public final void setGroupEnabled(int i6, boolean z2) {
        ((l) this.f15876d).setGroupEnabled(i6, z2);
    }

    @Override // android.view.Menu
    public final void setGroupVisible(int i6, boolean z2) {
        ((l) this.f15876d).setGroupVisible(i6, z2);
    }

    @Override // android.view.Menu
    public final void setQwertyMode(boolean z2) {
        this.f15876d.setQwertyMode(z2);
    }

    @Override // android.view.Menu
    public final int size() {
        return ((l) this.f15876d).size();
    }

    @Override // android.view.Menu
    public final SubMenu addSubMenu(int i6) {
        return ((l) this.f15876d).addSubMenu(i6);
    }

    @Override // android.view.Menu
    public final MenuItem add(int i6) {
        return f(((l) this.f15876d).add(i6));
    }

    @Override // android.view.Menu
    public final SubMenu addSubMenu(int i6, int i10, int i11, CharSequence charSequence) {
        return ((l) this.f15876d).addSubMenu(i6, i10, i11, charSequence);
    }

    @Override // android.view.Menu
    public final MenuItem add(int i6, int i10, int i11, CharSequence charSequence) {
        return f(((l) this.f15876d).a(i6, i10, i11, charSequence));
    }

    @Override // android.view.Menu
    public final SubMenu addSubMenu(int i6, int i10, int i11, int i12) {
        return ((l) this.f15876d).addSubMenu(i6, i10, i11, i12);
    }

    @Override // android.view.Menu
    public final MenuItem add(int i6, int i10, int i11, int i12) {
        return f(((l) this.f15876d).add(i6, i10, i11, i12));
    }
}
