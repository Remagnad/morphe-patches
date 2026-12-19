package com.samsung.android.rubin.sdk.module.inferenceengine.tpocontext;

import android.content.Intent;
import android.os.Bundle;
import com.samsung.android.rubin.sdk.common.ContractKey;
import com.samsung.android.rubin.sdk.common.ContractMapper;
import com.samsung.android.rubin.sdk.common.ContractMapperInterface;
import com.samsung.android.rubin.sdk.common.servicelocator.InjectorKt;
import com.samsung.android.rubin.sdk.common.servicelocator.RunestoneSdkSL;
import com.samsung.android.rubin.sdk.module.inferenceengine.tpocontext.model.TpoContextEvent;
import com.samsung.android.rubin.sdk.util.BundleExtensionFunctionKt;
import com.samsung.android.rubin.sdk.util.BundleExtensionFunctionKt$parseBundle$$inlined$inject$1;
import java.lang.reflect.Constructor;
import java.lang.reflect.Field;
import java.lang.reflect.InvocationTargetException;
import java.util.ArrayList;
import java.util.Iterator;
import kotlin.jvm.internal.k;
import mm.d;
import mm.n;
import um.c;
import um.e;

/* JADX INFO: loaded from: classes2.dex */
public final class V22TpoContextModule$registerListener$listener$1 extends k implements c {
    final /* synthetic */ e $onListen;
    final /* synthetic */ V22TpoContextModule this$0;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public V22TpoContextModule$registerListener$listener$1(V22TpoContextModule v22TpoContextModule, e eVar) {
        super(1);
        this.this$0 = v22TpoContextModule;
        this.$onListen = eVar;
    }

    @Override // um.c
    public /* bridge */ /* synthetic */ Object invoke(Object obj) throws IllegalAccessException, InstantiationException, InvocationTargetException {
        invoke((Intent) obj);
        return n.f17980a;
    }

    /* JADX WARN: Code duplicated, block: B:56:0x00ea A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:58:0x0028 A[SYNTHETIC] */
    public final void invoke(Intent intent) throws IllegalAccessException, InstantiationException, InvocationTargetException {
        Object obj;
        TpoContextEvent tpoContextEvent;
        Constructor<? extends ContractMapperInterface<?, ?>> constructor;
        InjectorKt.i(this.this$0.getLogger(), "TPO Changed");
        ArrayList<Bundle> parcelableArrayListExtra = intent != null ? intent.getParcelableArrayListExtra("tpo_snapshot") : null;
        if (parcelableArrayListExtra == null) {
            InjectorKt.e(this.this$0.getLogger(), "Bundle empty!! do not trigger onListen");
            return;
        }
        V22TpoContextModule v22TpoContextModule = this.this$0;
        e eVar = this.$onListen;
        ArrayList arrayList = new ArrayList();
        for (Bundle bundle : parcelableArrayListExtra) {
            gi.k.l(bundle, "it");
            RunestoneSdkSL runestoneSdkSL = RunestoneSdkSL.INSTANCE;
            d dVarF = gi.k.F(BundleExtensionFunctionKt$parseBundle$$inlined$inject$1.INSTANCE);
            Field[] declaredFields = TpoContextEvent.class.getDeclaredFields();
            int i6 = 0;
            Object objNewInstance = TpoContextEvent.class.getConstructor(new Class[0]).newInstance(new Object[0]);
            gi.k.l(declaredFields, "fields");
            int length = declaredFields.length;
            int i10 = 0;
            while (i10 < length) {
                Field field = declaredFields[i10];
                field.setAccessible(true);
                ContractKey contractKey = (ContractKey) field.getAnnotation(ContractKey.class);
                ContractMapper contractMapper = (ContractMapper) field.getAnnotation(ContractMapper.class);
                Class<? extends ContractMapperInterface<?, ?>> clsValue = contractMapper != null ? contractMapper.value() : null;
                ContractMapperInterface<?, ?> contractMapperInterfaceNewInstance = (clsValue == null || (constructor = clsValue.getConstructor(new Class[i6])) == null) ? null : constructor.newInstance(new Object[i6]);
                if (contractKey != null) {
                    try {
                        String strKey = contractKey.key();
                        if (strKey != null) {
                            Class<?> type = field.getType();
                            gi.k.l(type, "field.type");
                            if (contractMapperInterfaceNewInstance == null) {
                                contractMapperInterfaceNewInstance = null;
                            }
                            field.set(objNewInstance, BundleExtensionFunctionKt.get(bundle, strKey, type, field, contractMapperInterfaceNewInstance));
                        }
                    } catch (IllegalArgumentException e3) {
                        InjectorKt.e(BundleExtensionFunctionKt.m183parseBundle$lambda0(dVarF), "Bundle parsing error -> " + e3.getMessage() + " for " + field.getName());
                        if (contractKey.isMandatory()) {
                            objNewInstance = null;
                            tpoContextEvent = (TpoContextEvent) objNewInstance;
                            if (tpoContextEvent != null) {
                                arrayList.add(tpoContextEvent);
                            }
                        }
                    }
                }
                i10++;
                i6 = 0;
            }
            tpoContextEvent = (TpoContextEvent) objNewInstance;
            if (tpoContextEvent != null) {
                arrayList.add(tpoContextEvent);
            }
        }
        InjectorKt.d(v22TpoContextModule.getLogger(), "TPO Snapshot : " + arrayList);
        Iterator it = arrayList.iterator();
        while (true) {
            if (!it.hasNext()) {
                obj = null;
                break;
            }
            Object next = it.next();
            if (((TpoContextEvent) next).isTriggeredContext()) {
                obj = next;
                break;
            }
        }
        TpoContextEvent tpoContextEvent2 = (TpoContextEvent) obj;
        if (tpoContextEvent2 != null) {
            eVar.invoke(tpoContextEvent2, arrayList);
        } else {
            InjectorKt.e(v22TpoContextModule.getLogger(), "Empty triggered TPO!! do not trigger onListen");
        }
    }
}
