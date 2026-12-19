package bn;

import java.util.List;
import java.util.Map;

/* JADX INFO: loaded from: classes2.dex */
public interface b extends a {
    Object call(Object... objArr);

    Object callBy(Map map);

    String getName();

    List getParameters();

    p getReturnType();

    List getTypeParameters();

    s getVisibility();

    boolean isAbstract();

    boolean isFinal();

    boolean isOpen();

    boolean isSuspend();
}
