package j;

import android.app.Activity;
import android.content.Context;
import android.content.ContextWrapper;
import android.content.res.ColorStateList;
import android.content.res.TypedArray;
import android.content.res.XmlResourceParser;
import android.util.AttributeSet;
import android.util.Log;
import android.util.Xml;
import android.view.InflateException;
import android.view.Menu;
import android.view.MenuInflater;
import android.view.SubMenu;
import androidx.appcompat.widget.h1;
import androidx.appcompat.widget.x2;
import com.honeyspace.common.constants.ParserConstants;
import com.honeyspace.transition.data.AppTransitionParams;
import java.io.IOException;
import org.xmlpull.v1.XmlPullParserException;

/* JADX INFO: loaded from: classes.dex */
public final class k extends MenuInflater {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public static final Class[] f14688e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public static final Class[] f14689f;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Object[] f14690a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final Object[] f14691b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final Context f14692c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public Object f14693d;

    static {
        Class[] clsArr = {Context.class};
        f14688e = clsArr;
        f14689f = clsArr;
    }

    public k(Context context) {
        super(context);
        this.f14692c = context;
        Object[] objArr = {context};
        this.f14690a = objArr;
        this.f14691b = objArr;
    }

    public static Object a(Context context) {
        return (!(context instanceof Activity) && (context instanceof ContextWrapper)) ? a(((ContextWrapper) context).getBaseContext()) : context;
    }

    /* JADX WARN: Code duplicated, block: B:45:0x00f9 A[PHI: r9
      0x00f9: PHI (r9v2 boolean) = 
      (r9v6 boolean)
      (r9v7 boolean)
      (r9v8 boolean)
      (r9v9 boolean)
      (r9v4 boolean)
      (r9v10 boolean)
      (r9v11 boolean)
      (r9v12 boolean)
      (r9v13 boolean)
     binds: [B:40:0x00b8, B:44:0x00c8, B:17:0x0047, B:38:0x00b4, B:39:0x00b6, B:30:0x007a, B:36:0x009e, B:35:0x0088, B:26:0x0064] A[DONT_GENERATE, DONT_INLINE]] */
    public final void b(XmlResourceParser xmlResourceParser, AttributeSet attributeSet, Menu menu) throws XmlPullParserException, IOException {
        int i6;
        ColorStateList colorStateList;
        j jVar = new j(this, menu);
        int eventType = xmlResourceParser.getEventType();
        do {
            i6 = 2;
            if (eventType == 2) {
                String name = xmlResourceParser.getName();
                if (!name.equals("menu")) {
                    throw new RuntimeException("Expecting menu, got ".concat(name));
                }
                eventType = xmlResourceParser.next();
                break;
            }
            eventType = xmlResourceParser.next();
        } while (eventType != 1);
        boolean z2 = false;
        boolean z3 = false;
        String str = null;
        while (!z2) {
            if (eventType == 1) {
                throw new RuntimeException("Unexpected end of document");
            }
            Menu menu2 = jVar.f14663a;
            z2 = z2;
            z2 = z2;
            if (eventType != i6) {
                if (eventType == 3) {
                    String name2 = xmlResourceParser.getName();
                    if (z3 && name2.equals(str)) {
                        z3 = false;
                        str = null;
                    } else if (name2.equals("group")) {
                        jVar.f14664b = 0;
                        jVar.f14665c = 0;
                        jVar.f14666d = 0;
                        jVar.f14667e = 0;
                        jVar.f14668f = true;
                        jVar.f14669g = true;
                        z2 = z2;
                    } else if (name2.equals(ParserConstants.TAG_ITEM)) {
                        z2 = z2;
                        if (!jVar.f14670h) {
                            k.o oVar = jVar.f14687z;
                            if (oVar == null || !oVar.f15971a.hasSubMenu()) {
                                jVar.f14670h = true;
                                jVar.b(menu2.add(jVar.f14664b, jVar.f14671i, jVar.f14672j, jVar.f14673k));
                                z2 = z2;
                            } else {
                                jVar.f14670h = true;
                                jVar.b(menu2.addSubMenu(jVar.f14664b, jVar.f14671i, jVar.f14672j, jVar.f14673k).getItem());
                                z2 = z2;
                            }
                        }
                    } else {
                        z2 = z2;
                        if (name2.equals("menu")) {
                            z2 = true;
                        }
                    }
                }
            } else if (!z3) {
                String name3 = xmlResourceParser.getName();
                boolean zEquals = name3.equals("group");
                k kVar = jVar.E;
                if (zEquals) {
                    TypedArray typedArrayObtainStyledAttributes = kVar.f14692c.obtainStyledAttributes(attributeSet, d.a.f8220p);
                    jVar.f14664b = typedArrayObtainStyledAttributes.getResourceId(1, 0);
                    jVar.f14665c = typedArrayObtainStyledAttributes.getInt(3, 0);
                    jVar.f14666d = typedArrayObtainStyledAttributes.getInt(4, 0);
                    jVar.f14667e = typedArrayObtainStyledAttributes.getInt(5, 0);
                    jVar.f14668f = typedArrayObtainStyledAttributes.getBoolean(2, true);
                    jVar.f14669g = typedArrayObtainStyledAttributes.getBoolean(0, true);
                    typedArrayObtainStyledAttributes.recycle();
                    z2 = z2;
                } else if (name3.equals(ParserConstants.TAG_ITEM)) {
                    Context context = kVar.f14692c;
                    x2 x2Var = new x2(context, context.obtainStyledAttributes(attributeSet, d.a.f8221q));
                    jVar.f14671i = x2Var.i(2, 0);
                    jVar.f14672j = (x2Var.h(5, jVar.f14665c) & (-65536)) | (x2Var.h(6, jVar.f14666d) & 65535);
                    jVar.f14673k = x2Var.k(7);
                    jVar.f14674l = x2Var.k(8);
                    jVar.f14675m = x2Var.i(0, 0);
                    String strJ = x2Var.j(9);
                    jVar.f14676n = strJ == null ? (char) 0 : strJ.charAt(0);
                    jVar.f14677o = x2Var.h(16, AppTransitionParams.TransitionParams.FLAG_SCALE);
                    String strJ2 = x2Var.j(10);
                    jVar.f14678p = strJ2 == null ? (char) 0 : strJ2.charAt(0);
                    jVar.f14679q = x2Var.h(20, AppTransitionParams.TransitionParams.FLAG_SCALE);
                    if (x2Var.l(11)) {
                        jVar.f14680r = x2Var.a(11, false) ? 1 : 0;
                    } else {
                        jVar.f14680r = jVar.f14667e;
                    }
                    jVar.f14681s = x2Var.a(3, false);
                    jVar.f14682t = x2Var.a(4, jVar.f14668f);
                    jVar.f14683u = x2Var.a(1, jVar.f14669g);
                    jVar.f14684v = x2Var.h(21, -1);
                    jVar.f14686y = x2Var.j(12);
                    jVar.w = x2Var.i(13, 0);
                    jVar.f14685x = x2Var.j(15);
                    String strJ3 = x2Var.j(14);
                    boolean z9 = strJ3 != null;
                    if (z9 && jVar.w == 0 && jVar.f14685x == null) {
                        jVar.f14687z = (k.o) jVar.a(strJ3, f14689f, kVar.f14691b);
                    } else {
                        if (z9) {
                            Log.w("SupportMenuInflater", "Ignoring attribute 'actionProviderClass'. Action view already specified.");
                        }
                        jVar.f14687z = null;
                    }
                    jVar.A = x2Var.k(17);
                    jVar.B = x2Var.k(22);
                    if (x2Var.l(19)) {
                        jVar.D = h1.b(x2Var.h(19, -1), jVar.D);
                        colorStateList = null;
                    } else {
                        colorStateList = null;
                        jVar.D = null;
                    }
                    if (x2Var.l(18)) {
                        jVar.C = x2Var.b(18);
                    } else {
                        jVar.C = colorStateList;
                    }
                    x2Var.n();
                    jVar.f14670h = false;
                } else if (name3.equals("menu")) {
                    jVar.f14670h = true;
                    SubMenu subMenuAddSubMenu = menu2.addSubMenu(jVar.f14664b, jVar.f14671i, jVar.f14672j, jVar.f14673k);
                    jVar.b(subMenuAddSubMenu.getItem());
                    b(xmlResourceParser, attributeSet, subMenuAddSubMenu);
                } else {
                    str = name3;
                    z3 = true;
                }
            }
            eventType = xmlResourceParser.next();
            i6 = 2;
            z2 = z2;
            z3 = z3;
        }
    }

    @Override // android.view.MenuInflater
    public final void inflate(int i6, Menu menu) {
        if (!(menu instanceof t0.a)) {
            super.inflate(i6, menu);
            return;
        }
        XmlResourceParser layout = null;
        try {
            try {
                try {
                    layout = this.f14692c.getResources().getLayout(i6);
                    b(layout, Xml.asAttributeSet(layout), menu);
                    layout.close();
                } catch (XmlPullParserException e3) {
                    throw new InflateException("Error inflating menu XML", e3);
                }
            } catch (IOException e10) {
                throw new InflateException("Error inflating menu XML", e10);
            }
        } catch (Throwable th2) {
            if (layout != null) {
                layout.close();
            }
            throw th2;
        }
    }
}
