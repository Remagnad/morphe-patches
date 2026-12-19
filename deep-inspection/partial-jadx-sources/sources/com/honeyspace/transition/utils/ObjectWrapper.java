package com.honeyspace.transition.utils;

import android.os.Binder;
import android.os.IBinder;
import gi.k;
import kotlin.jvm.internal.f;

/* JADX INFO: loaded from: classes.dex */
public final class ObjectWrapper<T> extends Binder {
    public static final Companion Companion = new Companion(null);
    private T _object;

    public static final class Companion {
        private Companion() {
        }

        public /* synthetic */ Companion(f fVar) {
            this();
        }

        public final <T> T unwrap(IBinder iBinder) {
            if (iBinder instanceof ObjectWrapper) {
                return (T) ((ObjectWrapper) iBinder).get();
            }
            return null;
        }

        public final IBinder wrap(Object obj) {
            k.m(obj, "obj");
            return new ObjectWrapper(obj);
        }
    }

    public ObjectWrapper(T t10) {
        this._object = t10;
    }

    public final void clear() {
        this._object = null;
    }

    public final T get() {
        return this._object;
    }
}
