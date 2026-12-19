package com.honeyspace.common.reflection;

import android.content.Context;
import androidx.fragment.app.y;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import dagger.hilt.android.qualifiers.ApplicationContext;
import gi.k;
import java.lang.reflect.Field;
import javax.inject.Inject;
import javax.inject.Singleton;
import zn.b;

/* JADX INFO: loaded from: classes.dex */
@Singleton
public final class UserManagerReflection extends AbstractBaseReflection implements LogTag {
    private final Context context;
    public Object instance;
    private final String tag;

    @Inject
    public UserManagerReflection(@ApplicationContext Context context) {
        k.m(context, "context");
        this.context = context;
        this.tag = "UserManagerReflection";
        loadReflection(getClass(getBaseClassName()));
        try {
            Object systemService = context.getSystemService(Class.forName(getBaseClassName()));
            k.l(systemService, "context.getSystemService(c)");
            setInstance(systemService);
        } catch (Exception e3) {
            LogTagBuildersKt.info(this, "fail get UserManager " + e3);
        }
    }

    @Override // com.honeyspace.common.reflection.AbstractBaseReflection
    public String getBaseClassName() {
        return "android.os.UserManager";
    }

    public final Object getInstance() {
        Object obj = this.instance;
        if (obj != null) {
            return obj;
        }
        k.Z("instance");
        throw null;
    }

    @Override // com.honeyspace.common.log.LogTag
    public String getTag() {
        return this.tag;
    }

    public final boolean isSecondaryorGuestUser(int i6) {
        Field field;
        b bVarD = b.d(b.d(getInstance()).b("getUserInfo", Integer.valueOf(i6)).f26472b);
        try {
            Class superclass = bVarD.f26471a;
            try {
                field = (Field) b.a(superclass.getField("userType"));
            } catch (NoSuchFieldException e3) {
                while (true) {
                    try {
                        field = (Field) b.a(superclass.getDeclaredField("userType"));
                        break;
                    } catch (NoSuchFieldException unused) {
                        superclass = superclass.getSuperclass();
                        if (superclass == null) {
                            throw new y(e3);
                        }
                    }
                }
            }
            field.getType();
            String str = (String) field.get(bVarD.f26472b);
            Boolean bool = (Boolean) b.d(getInstance()).b("isUserTypeGuest", str).f26472b;
            if (k.d("android.os.usertype.full.SECONDARY", str)) {
                return true;
            }
            k.l(bool, "isGuest");
            return bool.booleanValue();
        } catch (Exception e10) {
            throw new y(e10);
        }
    }

    public final void setInstance(Object obj) {
        k.m(obj, "<set-?>");
        this.instance = obj;
    }
}
