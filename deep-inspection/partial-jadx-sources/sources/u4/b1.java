package u4;

import android.graphics.RectF;
import android.graphics.drawable.Drawable;
import android.view.View;
import com.google.android.material.tabs.TabLayout;
import java.util.ArrayDeque;
import java.util.ArrayList;
import java.util.LinkedHashMap;
import java.util.LinkedHashSet;
import java.util.TreeMap;
import java.util.TreeSet;
import java.util.concurrent.ConcurrentHashMap;
import java.util.concurrent.ConcurrentSkipListMap;

/* JADX INFO: loaded from: classes.dex */
public class b1 implements com.google.gson.internal.m {

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public static b1 f23523h;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f23524e;

    public b1() {
        this.f23524e = 23;
    }

    public static RectF a(TabLayout tabLayout, View view) {
        if (view == null) {
            return new RectF();
        }
        if (tabLayout.F || !(view instanceof z6.i)) {
            return new RectF(view.getLeft(), view.getTop(), view.getRight(), view.getBottom());
        }
        z6.i iVar = (z6.i) view;
        int contentWidth = iVar.getContentWidth();
        int contentHeight = iVar.getContentHeight();
        int iV = (int) k9.a.v(iVar.getContext(), 24);
        if (contentWidth < iV) {
            contentWidth = iV;
        }
        int right = (iVar.getRight() + iVar.getLeft()) / 2;
        int bottom = (iVar.getBottom() + iVar.getTop()) / 2;
        int i6 = contentWidth / 2;
        return new RectF(right - i6, bottom - (contentHeight / 2), i6 + right, (right / 2) + bottom);
    }

    public final synchronized d8.a b() {
        d8.a aVar;
        if (d8.a.A == null) {
            d8.a.A = new d8.a(new e8.b(0));
        }
        aVar = d8.a.A;
        gi.k.j(aVar);
        return aVar;
    }

    public void c(TabLayout tabLayout, View view, View view2, float f10, Drawable drawable) {
        RectF rectFA = a(tabLayout, view);
        RectF rectFA2 = a(tabLayout, view2);
        drawable.setBounds(e6.a.b(f10, (int) rectFA.left, (int) rectFA2.left), drawable.getBounds().top, e6.a.b(f10, (int) rectFA.right, (int) rectFA2.right), drawable.getBounds().bottom);
    }

    @Override // com.google.gson.internal.m
    public final Object e() {
        switch (this.f23524e) {
            case 14:
                return new TreeSet();
            case 15:
                return new LinkedHashSet();
            case 16:
                return new ArrayDeque();
            case 17:
                return new ArrayList();
            case 18:
                return new ConcurrentSkipListMap();
            case 19:
                return new ConcurrentHashMap();
            case 20:
                return new TreeMap();
            case 21:
                return new LinkedHashMap();
            default:
                return new com.google.gson.internal.l(true);
        }
    }

    public /* synthetic */ b1(int i6) {
        this.f23524e = i6;
    }

    /* JADX WARN: 'this' call moved to the top of the method (can break code semantics) */
    public /* synthetic */ b1(int i6, int i10) {
        this(0);
        this.f23524e = i6;
        switch (i6) {
            case 1:
                this(1);
                break;
            case 2:
                this(2);
                break;
            case 3:
                this(3);
                break;
            case 4:
                this(4);
                break;
            case 5:
                this(5);
                break;
            case 6:
                this(6);
                break;
            case 7:
                this(7);
                break;
            case 8:
                this(8);
                break;
            case 9:
                this(9);
                break;
            case 10:
                this(10);
                break;
            default:
                switch (i6) {
                    case 24:
                        this(24);
                        break;
                    case 25:
                        this(25);
                        break;
                    case 26:
                        this(26);
                        break;
                    case 27:
                        this(27);
                        break;
                    case 28:
                        this(28);
                        break;
                    case 29:
                        this(29);
                        break;
                    default:
                        break;
                }
                break;
        }
    }
}
