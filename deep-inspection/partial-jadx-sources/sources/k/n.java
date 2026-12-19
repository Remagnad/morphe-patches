package k;

import android.content.Context;
import android.content.Intent;
import android.content.res.ColorStateList;
import android.graphics.PorterDuff;
import android.graphics.drawable.Drawable;
import android.view.ActionProvider;
import android.view.ContextMenu;
import android.view.KeyEvent;
import android.view.LayoutInflater;
import android.view.MenuItem;
import android.view.SubMenu;
import android.view.View;
import android.view.ViewGroup;
import android.widget.LinearLayout;
import com.honeyspace.transition.data.AppTransitionParams;
import java.util.ArrayList;

/* JADX INFO: loaded from: classes.dex */
public final class n implements t0.b {
    public o A;
    public MenuItem.OnActionExpandListener B;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final int f15946a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final int f15947b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final int f15948c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final int f15949d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public CharSequence f15950e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public CharSequence f15951f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public Intent f15952g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public char f15953h;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public char f15955j;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public Drawable f15957l;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final l f15959n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public f0 f15960o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public MenuItem.OnMenuItemClickListener f15961p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public CharSequence f15962q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public CharSequence f15963r;

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    public int f15969y;

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    public View f15970z;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public int f15954i = AppTransitionParams.TransitionParams.FLAG_SCALE;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public int f15956k = AppTransitionParams.TransitionParams.FLAG_SCALE;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public int f15958m = 0;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public ColorStateList f15964s = null;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public PorterDuff.Mode f15965t = null;

    /* JADX INFO: renamed from: u, reason: collision with root package name */
    public boolean f15966u = false;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public boolean f15967v = false;
    public boolean w = false;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public int f15968x = 16;
    public boolean C = false;

    public n(l lVar, int i6, int i10, int i11, int i12, CharSequence charSequence, int i13) {
        this.f15959n = lVar;
        this.f15946a = i10;
        this.f15947b = i6;
        this.f15948c = i11;
        this.f15949d = i12;
        this.f15950e = charSequence;
        this.f15969y = i13;
    }

    public static void c(int i6, int i10, String str, StringBuilder sb2) {
        if ((i6 & i10) == i10) {
            sb2.append(str);
        }
    }

    @Override // t0.b
    public final t0.b a(o oVar) {
        o oVar2 = this.A;
        if (oVar2 != null) {
            oVar2.getClass();
        }
        this.f15970z = null;
        this.A = oVar;
        this.f15959n.p(true);
        o oVar3 = this.A;
        if (oVar3 != null) {
            oVar3.d(new j4.c(2, this));
        }
        return this;
    }

    @Override // t0.b
    public final o b() {
        return this.A;
    }

    @Override // android.view.MenuItem
    public final boolean collapseActionView() {
        if ((this.f15969y & 8) == 0) {
            return false;
        }
        if (this.f15970z == null) {
            return true;
        }
        MenuItem.OnActionExpandListener onActionExpandListener = this.B;
        if (onActionExpandListener == null || onActionExpandListener.onMenuItemActionCollapse(this)) {
            return this.f15959n.d(this);
        }
        return false;
    }

    public final Drawable d(Drawable drawable) {
        if (drawable != null && this.w && (this.f15966u || this.f15967v)) {
            drawable = drawable.mutate();
            if (this.f15966u) {
                s0.b.h(drawable, this.f15964s);
            }
            if (this.f15967v) {
                s0.b.i(drawable, this.f15965t);
            }
            this.w = false;
        }
        return drawable;
    }

    public final boolean e() {
        o oVar;
        if ((this.f15969y & 8) == 0) {
            return false;
        }
        if (this.f15970z == null && (oVar = this.A) != null) {
            this.f15970z = oVar.b(this);
        }
        return this.f15970z != null;
    }

    @Override // android.view.MenuItem
    public final boolean expandActionView() {
        if (!e()) {
            return false;
        }
        MenuItem.OnActionExpandListener onActionExpandListener = this.B;
        if (onActionExpandListener == null || onActionExpandListener.onMenuItemActionExpand(this)) {
            return this.f15959n.f(this);
        }
        return false;
    }

    public final boolean f() {
        return (this.f15968x & 32) == 32;
    }

    public final void g(boolean z2) {
        if (z2) {
            this.f15968x |= 32;
        } else {
            this.f15968x &= -33;
        }
    }

    @Override // android.view.MenuItem
    public final ActionProvider getActionProvider() {
        throw new UnsupportedOperationException("This is not supported, use MenuItemCompat.getActionProvider()");
    }

    @Override // android.view.MenuItem
    public final View getActionView() {
        View view = this.f15970z;
        if (view != null) {
            return view;
        }
        o oVar = this.A;
        if (oVar == null) {
            return null;
        }
        View viewB = oVar.b(this);
        this.f15970z = viewB;
        return viewB;
    }

    @Override // t0.b, android.view.MenuItem
    public final int getAlphabeticModifiers() {
        return this.f15956k;
    }

    @Override // android.view.MenuItem
    public final char getAlphabeticShortcut() {
        return this.f15955j;
    }

    @Override // t0.b, android.view.MenuItem
    public final CharSequence getContentDescription() {
        return this.f15962q;
    }

    @Override // android.view.MenuItem
    public final int getGroupId() {
        return this.f15947b;
    }

    @Override // android.view.MenuItem
    public final Drawable getIcon() {
        Drawable drawable = this.f15957l;
        if (drawable != null) {
            return d(drawable);
        }
        int i6 = this.f15958m;
        if (i6 == 0) {
            return null;
        }
        Drawable drawableE = k9.c.E(this.f15959n.f15920a, i6);
        this.f15958m = 0;
        this.f15957l = drawableE;
        return d(drawableE);
    }

    @Override // t0.b, android.view.MenuItem
    public final ColorStateList getIconTintList() {
        return this.f15964s;
    }

    @Override // t0.b, android.view.MenuItem
    public final PorterDuff.Mode getIconTintMode() {
        return this.f15965t;
    }

    @Override // android.view.MenuItem
    public final Intent getIntent() {
        return this.f15952g;
    }

    @Override // android.view.MenuItem
    public final int getItemId() {
        return this.f15946a;
    }

    @Override // android.view.MenuItem
    public final ContextMenu.ContextMenuInfo getMenuInfo() {
        return null;
    }

    @Override // t0.b, android.view.MenuItem
    public final int getNumericModifiers() {
        return this.f15954i;
    }

    @Override // android.view.MenuItem
    public final char getNumericShortcut() {
        return this.f15953h;
    }

    @Override // android.view.MenuItem
    public final int getOrder() {
        return this.f15948c;
    }

    @Override // android.view.MenuItem
    public final SubMenu getSubMenu() {
        return this.f15960o;
    }

    @Override // android.view.MenuItem
    public final CharSequence getTitle() {
        return this.f15950e;
    }

    @Override // android.view.MenuItem
    public final CharSequence getTitleCondensed() {
        CharSequence charSequence = this.f15951f;
        return charSequence != null ? charSequence : this.f15950e;
    }

    @Override // t0.b, android.view.MenuItem
    public final CharSequence getTooltipText() {
        return this.f15963r;
    }

    @Override // android.view.MenuItem
    public final boolean hasSubMenu() {
        return this.f15960o != null;
    }

    @Override // android.view.MenuItem
    public final boolean isActionViewExpanded() {
        return this.C;
    }

    @Override // android.view.MenuItem
    public final boolean isCheckable() {
        return (this.f15968x & 1) == 1;
    }

    @Override // android.view.MenuItem
    public final boolean isChecked() {
        return (this.f15968x & 2) == 2;
    }

    @Override // android.view.MenuItem
    public final boolean isEnabled() {
        return (this.f15968x & 16) != 0;
    }

    @Override // android.view.MenuItem
    public final boolean isVisible() {
        o oVar = this.A;
        if (oVar == null || !oVar.c()) {
            return (this.f15968x & 8) == 0;
        }
        return (this.f15968x & 8) == 0 && this.A.a();
    }

    @Override // android.view.MenuItem
    public final MenuItem setActionProvider(ActionProvider actionProvider) {
        throw new UnsupportedOperationException("This is not supported, use MenuItemCompat.setActionProvider()");
    }

    @Override // android.view.MenuItem
    public final MenuItem setActionView(View view) {
        int i6;
        this.f15970z = view;
        this.A = null;
        if (view != null && view.getId() == -1 && (i6 = this.f15946a) > 0) {
            view.setId(i6);
        }
        l lVar = this.f15959n;
        lVar.f15930k = true;
        lVar.p(true);
        return this;
    }

    @Override // android.view.MenuItem
    public final MenuItem setAlphabeticShortcut(char c3) {
        if (this.f15955j == c3) {
            return this;
        }
        this.f15955j = Character.toLowerCase(c3);
        this.f15959n.p(false);
        return this;
    }

    @Override // android.view.MenuItem
    public final MenuItem setCheckable(boolean z2) {
        int i6 = this.f15968x;
        int i10 = (z2 ? 1 : 0) | (i6 & (-2));
        this.f15968x = i10;
        if (i6 != i10) {
            this.f15959n.p(false);
        }
        return this;
    }

    @Override // android.view.MenuItem
    public final MenuItem setChecked(boolean z2) {
        int i6 = this.f15968x;
        int i10 = i6 & 4;
        l lVar = this.f15959n;
        if (i10 != 0) {
            lVar.getClass();
            ArrayList arrayList = lVar.f15925f;
            int size = arrayList.size();
            lVar.w();
            for (int i11 = 0; i11 < size; i11++) {
                n nVar = (n) arrayList.get(i11);
                if (nVar.f15947b == this.f15947b) {
                    if (((nVar.f15968x & 4) != 0) && nVar.isCheckable()) {
                        boolean z3 = nVar == this;
                        int i12 = nVar.f15968x;
                        int i13 = (z3 ? 2 : 0) | (i12 & (-3));
                        nVar.f15968x = i13;
                        if (i12 != i13) {
                            nVar.f15959n.p(false);
                        }
                    }
                }
            }
            lVar.v();
        } else {
            int i14 = (z2 ? 2 : 0) | (i6 & (-3));
            this.f15968x = i14;
            if (i6 != i14) {
                lVar.p(false);
            }
        }
        return this;
    }

    @Override // android.view.MenuItem
    public final /* bridge */ /* synthetic */ MenuItem setContentDescription(CharSequence charSequence) {
        setContentDescription(charSequence);
        return this;
    }

    @Override // android.view.MenuItem
    public final MenuItem setEnabled(boolean z2) {
        if (z2) {
            this.f15968x |= 16;
        } else {
            this.f15968x &= -17;
        }
        this.f15959n.p(false);
        return this;
    }

    @Override // android.view.MenuItem
    public final MenuItem setIcon(Drawable drawable) {
        this.f15958m = 0;
        this.f15957l = drawable;
        this.w = true;
        this.f15959n.p(false);
        return this;
    }

    @Override // t0.b, android.view.MenuItem
    public final MenuItem setIconTintList(ColorStateList colorStateList) {
        this.f15964s = colorStateList;
        this.f15966u = true;
        this.w = true;
        this.f15959n.p(false);
        return this;
    }

    @Override // t0.b, android.view.MenuItem
    public final MenuItem setIconTintMode(PorterDuff.Mode mode) {
        this.f15965t = mode;
        this.f15967v = true;
        this.w = true;
        this.f15959n.p(false);
        return this;
    }

    @Override // android.view.MenuItem
    public final MenuItem setIntent(Intent intent) {
        this.f15952g = intent;
        return this;
    }

    @Override // android.view.MenuItem
    public final MenuItem setNumericShortcut(char c3) {
        if (this.f15953h == c3) {
            return this;
        }
        this.f15953h = c3;
        this.f15959n.p(false);
        return this;
    }

    @Override // android.view.MenuItem
    public final MenuItem setOnActionExpandListener(MenuItem.OnActionExpandListener onActionExpandListener) {
        this.B = onActionExpandListener;
        return this;
    }

    @Override // android.view.MenuItem
    public final MenuItem setOnMenuItemClickListener(MenuItem.OnMenuItemClickListener onMenuItemClickListener) {
        this.f15961p = onMenuItemClickListener;
        return this;
    }

    @Override // android.view.MenuItem
    public final MenuItem setShortcut(char c3, char c7) {
        this.f15953h = c3;
        this.f15955j = Character.toLowerCase(c7);
        this.f15959n.p(false);
        return this;
    }

    @Override // android.view.MenuItem
    public final void setShowAsAction(int i6) {
        int i10 = i6 & 3;
        if (i10 != 0 && i10 != 1 && i10 != 2) {
            throw new IllegalArgumentException("SHOW_AS_ACTION_ALWAYS, SHOW_AS_ACTION_IF_ROOM, and SHOW_AS_ACTION_NEVER are mutually exclusive.");
        }
        this.f15969y = i6;
        l lVar = this.f15959n;
        lVar.f15930k = true;
        lVar.p(true);
    }

    @Override // android.view.MenuItem
    public final MenuItem setShowAsActionFlags(int i6) {
        setShowAsAction(i6);
        return this;
    }

    @Override // android.view.MenuItem
    public final MenuItem setTitle(CharSequence charSequence) {
        this.f15950e = charSequence;
        this.f15959n.p(false);
        f0 f0Var = this.f15960o;
        if (f0Var != null) {
            f0Var.setHeaderTitle(charSequence);
        }
        return this;
    }

    @Override // android.view.MenuItem
    public final MenuItem setTitleCondensed(CharSequence charSequence) {
        this.f15951f = charSequence;
        this.f15959n.p(false);
        return this;
    }

    @Override // android.view.MenuItem
    public final /* bridge */ /* synthetic */ MenuItem setTooltipText(CharSequence charSequence) {
        setTooltipText(charSequence);
        return this;
    }

    @Override // android.view.MenuItem
    public final MenuItem setVisible(boolean z2) {
        int i6 = this.f15968x;
        int i10 = (z2 ? 0 : 8) | (i6 & (-9));
        this.f15968x = i10;
        if (i6 != i10) {
            l lVar = this.f15959n;
            lVar.f15927h = true;
            lVar.p(true);
        }
        return this;
    }

    public final String toString() {
        CharSequence charSequence = this.f15950e;
        if (charSequence != null) {
            return charSequence.toString();
        }
        return null;
    }

    @Override // t0.b, android.view.MenuItem
    public final t0.b setContentDescription(CharSequence charSequence) {
        this.f15962q = charSequence;
        this.f15959n.p(false);
        return this;
    }

    @Override // t0.b, android.view.MenuItem
    public final t0.b setTooltipText(CharSequence charSequence) {
        this.f15963r = charSequence;
        this.f15959n.p(false);
        return this;
    }

    @Override // t0.b, android.view.MenuItem
    public final MenuItem setAlphabeticShortcut(char c3, int i6) {
        if (this.f15955j == c3 && this.f15956k == i6) {
            return this;
        }
        this.f15955j = Character.toLowerCase(c3);
        this.f15956k = KeyEvent.normalizeMetaState(i6);
        this.f15959n.p(false);
        return this;
    }

    @Override // t0.b, android.view.MenuItem
    public final MenuItem setNumericShortcut(char c3, int i6) {
        if (this.f15953h == c3 && this.f15954i == i6) {
            return this;
        }
        this.f15953h = c3;
        this.f15954i = KeyEvent.normalizeMetaState(i6);
        this.f15959n.p(false);
        return this;
    }

    @Override // t0.b, android.view.MenuItem
    public final MenuItem setShortcut(char c3, char c7, int i6, int i10) {
        this.f15953h = c3;
        this.f15954i = KeyEvent.normalizeMetaState(i6);
        this.f15955j = Character.toLowerCase(c7);
        this.f15956k = KeyEvent.normalizeMetaState(i10);
        this.f15959n.p(false);
        return this;
    }

    @Override // android.view.MenuItem
    public final MenuItem setIcon(int i6) {
        this.f15957l = null;
        this.f15958m = i6;
        this.w = true;
        this.f15959n.p(false);
        return this;
    }

    @Override // android.view.MenuItem
    public final MenuItem setTitle(int i6) {
        setTitle(this.f15959n.f15920a.getString(i6));
        return this;
    }

    @Override // android.view.MenuItem
    public final MenuItem setActionView(int i6) {
        int i10;
        l lVar = this.f15959n;
        Context context = lVar.f15920a;
        View viewInflate = LayoutInflater.from(context).inflate(i6, (ViewGroup) new LinearLayout(context), false);
        this.f15970z = viewInflate;
        this.A = null;
        if (viewInflate != null && viewInflate.getId() == -1 && (i10 = this.f15946a) > 0) {
            viewInflate.setId(i10);
        }
        lVar.f15930k = true;
        lVar.p(true);
        return this;
    }
}
