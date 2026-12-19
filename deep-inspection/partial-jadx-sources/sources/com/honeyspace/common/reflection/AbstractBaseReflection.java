package com.honeyspace.common.reflection;

import android.support.v4.media.e;
import android.util.Log;
import com.honeyspace.ui.common.parser.a;
import java.lang.reflect.Constructor;
import java.lang.reflect.Field;
import java.lang.reflect.InvocationTargetException;
import java.lang.reflect.Method;
import java.util.ArrayList;
import java.util.HashMap;

/* JADX INFO: loaded from: classes.dex */
public abstract class AbstractBaseReflection {
    private static final String TAG = "AbstractBaseReflection";
    protected Class<?> mBaseClass = null;
    private ArrayList<String> mNameList = new ArrayList<>();
    private ArrayList<Object> mReflectionList = new ArrayList<>();
    private HashMap<String, Class<?>> mClassMap = new HashMap<>();

    public AbstractBaseReflection() {
        loadReflection();
    }

    private void addReflectionInstance(String str, Object obj) {
        synchronized (this.mNameList) {
            this.mNameList.add(str);
            this.mReflectionList.add(obj);
        }
    }

    private Object getReflectionInstance(String str) {
        synchronized (this.mNameList) {
            try {
                if (str == null) {
                    return null;
                }
                int size = this.mNameList.size();
                for (int i6 = 0; i6 < size; i6++) {
                    String str2 = this.mNameList.get(i6);
                    int length = str2.length();
                    if (length == str.length()) {
                        int i10 = length - 1;
                        char[] charArray = str2.toCharArray();
                        char[] charArray2 = str.toCharArray();
                        for (int i11 = 0; i11 < length; i11++) {
                            char c3 = charArray[i11];
                            if ((charArray2[i11] & c3) != c3) {
                                break;
                            }
                            if (i11 == i10) {
                                return this.mReflectionList.get(i6);
                            }
                        }
                    }
                }
                return null;
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    private String getUniqueConstructorName(Class<?>[] clsArr) {
        String baseClassName = getBaseClassName();
        if (clsArr == null) {
            return a.j(baseClassName, "_EMPTY");
        }
        for (Class<?> cls : clsArr) {
            try {
                baseClassName = baseClassName + cls.getName();
            } catch (NullPointerException e3) {
                System.err.println(getBaseClassName() + " getUniqueConstructorName " + e3);
            }
        }
        return baseClassName;
    }

    private String getUniqueFieldName(String str) {
        return e.q("FIELD_", str);
    }

    private String getUniqueMethodName(String str, Class<?>[] clsArr) {
        if (clsArr == null) {
            return str;
        }
        StringBuilder sbO = a.o(str);
        for (Class<?> cls : clsArr) {
            if (cls != null) {
                sbO.append(cls.getName());
            }
        }
        return sbO.toString();
    }

    public Object createInstance() {
        return createInstance(new Object[0]);
    }

    public abstract String getBaseClassName();

    public boolean getBooleanStaticValue(String str, boolean z2) {
        Object staticValue = getStaticValue(str);
        return staticValue == null ? z2 : ((Boolean) staticValue).booleanValue();
    }

    public Class<?> getClass(String str) {
        try {
            return Class.forName(str);
        } catch (ClassNotFoundException e3) {
            System.err.println(str + " Unable to load class " + e3);
            return null;
        }
    }

    public Class<?> getClassType() {
        return this.mBaseClass;
    }

    public double getDoubleStaticValue(String str, double d3) {
        Object staticValue = getStaticValue(str);
        return staticValue == null ? d3 : ((Double) staticValue).doubleValue();
    }

    public float getFloatStaticValue(String str, float f10) {
        Object staticValue = getStaticValue(str);
        return staticValue == null ? f10 : ((Float) staticValue).floatValue();
    }

    public int getIntStaticValue(String str, int i6) {
        Object staticValue = getStaticValue(str);
        return staticValue == null ? i6 : ((Integer) staticValue).intValue();
    }

    public long getLongStaticValue(String str, long j10) {
        Object staticValue = getStaticValue(str);
        return staticValue == null ? j10 : ((Long) staticValue).longValue();
    }

    public Object getNormalValue(Object obj, String str) {
        if (obj == null || str == null || str.isEmpty()) {
            e.y("Cannot get value : ", str, getBaseClassName());
            return null;
        }
        Field fieldLoadFieldIfNeeded = loadFieldIfNeeded(str);
        if (fieldLoadFieldIfNeeded == null) {
            Log.i(getBaseClassName(), "Cannot get value : ".concat(str));
            return null;
        }
        try {
            return fieldLoadFieldIfNeeded.get(obj);
        } catch (IllegalAccessException e3) {
            System.err.println(getBaseClassName() + " IllegalAccessException encountered get " + str + e3);
            return null;
        }
    }

    public Object getStaticValue(String str) {
        if (this.mBaseClass == null || str == null || str.isEmpty()) {
            e.y("Cannot get static value : ", str, getBaseClassName());
            return null;
        }
        try {
            try {
                Field declaredField = this.mBaseClass.getDeclaredField(str);
                declaredField.setAccessible(true);
                return declaredField.get(null);
            } catch (IllegalAccessException e3) {
                System.err.println(getBaseClassName() + " IllegalAccessException encountered get " + str + e3);
                return null;
            } catch (NoSuchFieldException unused) {
                return this.mBaseClass.getField(str).get(null);
            }
        } catch (IllegalAccessException e10) {
            System.err.println(getBaseClassName() + " IllegalAccessException encountered get " + str + e10);
            return null;
        } catch (NoSuchFieldException e11) {
            System.err.println(getBaseClassName() + " No field " + e11);
            return null;
        }
    }

    public String getStringStaticValue(String str, String str2) {
        Object staticValue = getStaticValue(str);
        return staticValue == null ? str2 : (String) staticValue;
    }

    public Object invokeNormalMethod(Object obj, String str) {
        return invokeNormalMethod(obj, str, new Object[0]);
    }

    public Object invokeStaticMethod(String str) {
        return invokeStaticMethod(str, new Object[0]);
    }

    public Class<?> loadClassIfNeeded(String str) {
        Class<?> cls = this.mClassMap.get(str);
        if (cls == null && (cls = getClass(str)) != null) {
            this.mClassMap.put(str, cls);
        }
        return cls;
    }

    public Constructor loadConstructorIfNeeded(Class<?>[] clsArr) {
        String uniqueConstructorName = getUniqueConstructorName(clsArr);
        Object reflectionInstance = getReflectionInstance(uniqueConstructorName);
        if (reflectionInstance != null) {
            return (Constructor) reflectionInstance;
        }
        Constructor<?> declaredConstructor = null;
        if (this.mBaseClass != null && uniqueConstructorName != null && !uniqueConstructorName.isEmpty()) {
            if (clsArr == null) {
                clsArr = new Class[0];
            }
            try {
                try {
                    Constructor<?> constructor = this.mBaseClass.getConstructor(clsArr);
                    addReflectionInstance(uniqueConstructorName, constructor);
                    return constructor;
                } catch (NoSuchMethodException e3) {
                    System.err.println(getBaseClassName() + " No method " + e3);
                }
            } catch (NoSuchMethodException unused) {
                declaredConstructor = this.mBaseClass.getDeclaredConstructor(clsArr);
                declaredConstructor.setAccessible(true);
                addReflectionInstance(uniqueConstructorName, declaredConstructor);
                return declaredConstructor;
            }
        }
        return declaredConstructor;
    }

    public Field loadFieldIfNeeded(String str) {
        Field declaredField = null;
        if (str != null && !str.isEmpty()) {
            String uniqueFieldName = getUniqueFieldName(str);
            Object reflectionInstance = getReflectionInstance(uniqueFieldName);
            if (reflectionInstance != null) {
                return (Field) reflectionInstance;
            }
            Class<?> cls = this.mBaseClass;
            if (cls == null) {
                return null;
            }
            try {
                try {
                    Field field = cls.getField(str);
                    addReflectionInstance(uniqueFieldName, field);
                    return field;
                } catch (NoSuchFieldException e3) {
                    System.err.println(getBaseClassName() + " No field " + e3);
                }
            } catch (NoSuchFieldException unused) {
                declaredField = this.mBaseClass.getDeclaredField(str);
                declaredField.setAccessible(true);
                addReflectionInstance(uniqueFieldName, declaredField);
                return declaredField;
            }
        }
        return declaredField;
    }

    public Method loadMethodIfNeeded(String str, Class<?>[] clsArr) {
        String uniqueMethodName = getUniqueMethodName(str, clsArr);
        Object reflectionInstance = getReflectionInstance(uniqueMethodName);
        if (reflectionInstance != null) {
            return (Method) reflectionInstance;
        }
        if (this.mBaseClass != null && str != null && !str.isEmpty()) {
            if (clsArr == null) {
                clsArr = new Class[0];
            }
            try {
                try {
                    Method method = this.mBaseClass.getMethod(str, clsArr);
                    addReflectionInstance(uniqueMethodName, method);
                    return method;
                } catch (NoSuchMethodException e3) {
                    System.err.println(getBaseClassName() + " No method " + e3);
                }
            } catch (NoSuchMethodException unused) {
                Method declaredMethod = this.mBaseClass.getDeclaredMethod(str, clsArr);
                declaredMethod.setAccessible(true);
                addReflectionInstance(uniqueMethodName, declaredMethod);
                return declaredMethod;
            }
        }
        return null;
    }

    public void loadReflection() {
        loadReflection(getBaseClassName());
    }

    public void loadStaticFields() {
    }

    public void setNormalValue(Object obj, String str, Object obj2) {
        if (obj == null || str == null || str.isEmpty()) {
            e.y("Cannot set value : ", str, getBaseClassName());
            return;
        }
        Field fieldLoadFieldIfNeeded = loadFieldIfNeeded(str);
        if (fieldLoadFieldIfNeeded == null) {
            Log.i(getBaseClassName(), "Cannot set value : ".concat(str));
            return;
        }
        try {
            fieldLoadFieldIfNeeded.set(obj, obj2);
        } catch (IllegalAccessException e3) {
            System.err.println(getBaseClassName() + " IllegalAccessException encountered set " + str + e3);
        }
    }

    public Object createInstance(Object... objArr) {
        return createInstance(null, objArr);
    }

    public Object invokeNormalMethod(Object obj, String str, Object... objArr) {
        return invokeNormalMethod(obj, str, null, objArr);
    }

    public Object invokeStaticMethod(String str, Object... objArr) {
        return invokeStaticMethod(str, null, objArr);
    }

    public void loadReflection(String str) {
        loadReflection(getClass(str));
    }

    public Object createInstance(Class<?>[] clsArr, Object... objArr) {
        if (objArr == null) {
            objArr = new Object[0];
        }
        Constructor constructorLoadConstructorIfNeeded = loadConstructorIfNeeded(clsArr);
        if (constructorLoadConstructorIfNeeded == null) {
            Log.i(getBaseClassName(), "Cannot invoke there's no constructor.");
            return null;
        }
        try {
            constructorLoadConstructorIfNeeded.setAccessible(true);
            return constructorLoadConstructorIfNeeded.newInstance(objArr);
        } catch (IllegalAccessException e3) {
            System.err.println(getBaseClassName() + " IllegalAccessException encountered invoking constructor " + e3);
            return null;
        } catch (InstantiationException e10) {
            e10.printStackTrace();
            System.err.println(getBaseClassName() + " InstantiationException encountered invoking constructor " + e10);
            return null;
        } catch (InvocationTargetException e11) {
            System.err.println(getBaseClassName() + " InvocationTargetException encountered invoking constructor " + e11);
            return null;
        }
    }

    public Object invokeNormalMethod(Object obj, String str, Class<?>[] clsArr, Object... objArr) {
        if (obj != null && str != null && !str.isEmpty()) {
            if (objArr == null) {
                objArr = new Object[0];
            }
            Method methodLoadMethodIfNeeded = loadMethodIfNeeded(str, clsArr);
            if (methodLoadMethodIfNeeded == null) {
                Log.i(getBaseClassName(), "Cannot invoke there's no method reflection : ".concat(str));
                return null;
            }
            try {
                return methodLoadMethodIfNeeded.invoke(obj, objArr);
            } catch (IllegalAccessException e3) {
                System.err.println(getBaseClassName() + " IllegalAccessException encountered invoking " + str + e3);
                return null;
            } catch (InvocationTargetException e10) {
                System.err.println(getBaseClassName() + " InvocationTargetException encountered invoking " + str + e10);
                e10.printStackTrace();
                return null;
            }
        }
        e.y("Cannot invoke ", str, getBaseClassName());
        return null;
    }

    public Object invokeStaticMethod(String str, Class<?>[] clsArr, Object... objArr) {
        if (str != null && !str.isEmpty()) {
            if (objArr == null) {
                objArr = new Object[0];
            }
            Method methodLoadMethodIfNeeded = loadMethodIfNeeded(str, clsArr);
            if (methodLoadMethodIfNeeded == null) {
                Log.i(getBaseClassName(), "Cannot invoke there's no method reflection : ".concat(str));
                return null;
            }
            try {
                return methodLoadMethodIfNeeded.invoke(null, objArr);
            } catch (IllegalAccessException e3) {
                System.err.println(getBaseClassName() + " IllegalAccessException encountered invoking " + str + e3);
                return null;
            } catch (InvocationTargetException e10) {
                System.err.println(getBaseClassName() + " InvocationTargetException encountered invoking " + str + e10);
                return null;
            }
        }
        e.y("Cannot invoke ", str, getBaseClassName());
        return null;
    }

    public void loadReflection(Class<?> cls) {
        this.mBaseClass = cls;
        if (cls == null) {
            Log.i(TAG, "There's no class.");
        } else {
            loadStaticFields();
        }
    }

    public AbstractBaseReflection(String str) {
        loadReflection(str);
    }

    public AbstractBaseReflection(Class<?> cls) {
        loadReflection(cls);
    }
}
