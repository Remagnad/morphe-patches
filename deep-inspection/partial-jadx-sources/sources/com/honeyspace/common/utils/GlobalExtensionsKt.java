package com.honeyspace.common.utils;

import android.content.Context;
import androidx.lifecycle.HasDefaultViewModelProviderFactory;
import androidx.lifecycle.ViewModel;
import androidx.lifecycle.ViewModelStoreOwner;
import gi.k;
import mm.d;

/* JADX INFO: loaded from: classes.dex */
public final class GlobalExtensionsKt {
    public static final <T> T requireSystemService(Context context) {
        k.m(context, "<this>");
        k.Y();
        throw null;
    }

    /* JADX WARN: Multi-variable type inference failed */
    public static final <T> T unsafeCast(Object obj) {
        k.m(obj, "<this>");
        return obj;
    }

    public static final <VM extends ViewModel, T extends HasDefaultViewModelProviderFactory & ViewModelStoreOwner> d viewModels(T t10, um.a aVar, um.a aVar2) {
        k.m(t10, "<this>");
        if (aVar == null) {
            new GlobalExtensionsKt$viewModels$factoryPromise$1(t10);
        }
        if (aVar2 == null) {
            new GlobalExtensionsKt$viewModels$storePromise$1(t10);
        }
        k.Y();
        throw null;
    }

    public static d viewModels$default(HasDefaultViewModelProviderFactory hasDefaultViewModelProviderFactory, um.a aVar, um.a aVar2, int i6, Object obj) {
        if ((i6 & 1) != 0) {
            aVar = null;
        }
        if ((i6 & 2) != 0) {
            aVar2 = null;
        }
        k.m(hasDefaultViewModelProviderFactory, "<this>");
        if (aVar == null) {
            new GlobalExtensionsKt$viewModels$factoryPromise$1(hasDefaultViewModelProviderFactory);
        }
        if (aVar2 == null) {
            new GlobalExtensionsKt$viewModels$storePromise$1(hasDefaultViewModelProviderFactory);
        }
        k.Y();
        throw null;
    }
}
