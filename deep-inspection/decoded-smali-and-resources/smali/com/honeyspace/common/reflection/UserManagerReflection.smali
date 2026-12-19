.class public final Lcom/honeyspace/common/reflection/UserManagerReflection;
.super Lcom/honeyspace/common/reflection/AbstractBaseReflection;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/common/log/LogTag;


# annotations
.annotation runtime Ljavax/inject/Singleton;
.end annotation


# instance fields
.field private final context:Landroid/content/Context;

.field public instance:Ljava/lang/Object;

.field private final tag:Ljava/lang/String;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 2
    .param p1    # Landroid/content/Context;
        .annotation runtime Ldagger/hilt/android/qualifiers/ApplicationContext;
        .end annotation
    .end param
    .annotation runtime Ljavax/inject/Inject;
    .end annotation

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/honeyspace/common/reflection/AbstractBaseReflection;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/common/reflection/UserManagerReflection;->context:Landroid/content/Context;

    const-string v0, "UserManagerReflection"

    iput-object v0, p0, Lcom/honeyspace/common/reflection/UserManagerReflection;->tag:Ljava/lang/String;

    invoke-virtual {p0}, Lcom/honeyspace/common/reflection/UserManagerReflection;->getBaseClassName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/honeyspace/common/reflection/AbstractBaseReflection;->getClass(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/honeyspace/common/reflection/AbstractBaseReflection;->loadReflection(Ljava/lang/Class;)V

    :try_start_0
    invoke-virtual {p0}, Lcom/honeyspace/common/reflection/UserManagerReflection;->getBaseClassName()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    const-string v0, "context.getSystemService(c)"

    invoke-static {p1, v0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Lcom/honeyspace/common/reflection/UserManagerReflection;->setInstance(Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "fail get UserManager "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    :goto_0
    return-void
.end method


# virtual methods
.method public getBaseClassName()Ljava/lang/String;
    .locals 0

    const-string p0, "android.os.UserManager"

    return-object p0
.end method

.method public final getInstance()Ljava/lang/Object;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/common/reflection/UserManagerReflection;->instance:Ljava/lang/Object;

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    const-string p0, "instance"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/common/reflection/UserManagerReflection;->tag:Ljava/lang/String;

    return-object p0
.end method

.method public final isSecondaryorGuestUser(I)Z
    .locals 6

    invoke-virtual {p0}, Lcom/honeyspace/common/reflection/UserManagerReflection;->getInstance()Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lzn/b;->d(Ljava/lang/Object;)Lzn/b;

    move-result-object v0

    const/4 v1, 0x1

    new-array v2, v1, [Ljava/lang/Object;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    const/4 v3, 0x0

    aput-object p1, v2, v3

    const-string p1, "getUserInfo"

    invoke-virtual {v0, p1, v2}, Lzn/b;->b(Ljava/lang/String;[Ljava/lang/Object;)Lzn/b;

    move-result-object p1

    iget-object p1, p1, Lzn/b;->b:Ljava/lang/Object;

    invoke-static {p1}, Lzn/b;->d(Ljava/lang/Object;)Lzn/b;

    move-result-object p1

    const-string v0, "userType"

    :try_start_0
    iget-object v2, p1, Lzn/b;->a:Ljava/lang/Class;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_2

    :try_start_1
    invoke-virtual {v2, v0}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v4

    invoke-static {v4}, Lzn/b;->a(Ljava/lang/reflect/AccessibleObject;)Ljava/lang/reflect/AccessibleObject;

    move-result-object v4

    check-cast v4, Ljava/lang/reflect/Field;
    :try_end_1
    .catch Ljava/lang/NoSuchFieldException; {:try_start_1 .. :try_end_1} :catch_0
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_2

    goto :goto_1

    :catch_0
    move-exception v4

    :goto_0
    :try_start_2
    invoke-virtual {v2, v0}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v5

    invoke-static {v5}, Lzn/b;->a(Ljava/lang/reflect/AccessibleObject;)Ljava/lang/reflect/AccessibleObject;

    move-result-object v5

    check-cast v5, Ljava/lang/reflect/Field;
    :try_end_2
    .catch Ljava/lang/NoSuchFieldException; {:try_start_2 .. :try_end_2} :catch_1
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_2

    move-object v4, v5

    :goto_1
    :try_start_3
    invoke-virtual {v4}, Ljava/lang/reflect/Field;->getType()Ljava/lang/Class;

    iget-object p1, p1, Lzn/b;->b:Ljava/lang/Object;

    invoke-virtual {v4, p1}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_2

    check-cast p1, Ljava/lang/String;

    invoke-virtual {p0}, Lcom/honeyspace/common/reflection/UserManagerReflection;->getInstance()Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Lzn/b;->d(Ljava/lang/Object;)Lzn/b;

    move-result-object p0

    new-array v0, v1, [Ljava/lang/Object;

    aput-object p1, v0, v3

    const-string v2, "isUserTypeGuest"

    invoke-virtual {p0, v2, v0}, Lzn/b;->b(Ljava/lang/String;[Ljava/lang/Object;)Lzn/b;

    move-result-object p0

    iget-object p0, p0, Lzn/b;->b:Ljava/lang/Object;

    check-cast p0, Ljava/lang/Boolean;

    const-string v0, "android.os.usertype.full.SECONDARY"

    invoke-static {v0, p1}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_1

    const-string p1, "isGuest"

    invoke-static {p0, p1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    if-eqz p0, :cond_0

    goto :goto_2

    :cond_0
    move v1, v3

    :cond_1
    :goto_2
    return v1

    :catch_1
    :try_start_4
    invoke-virtual {v2}, Ljava/lang/Class;->getSuperclass()Ljava/lang/Class;

    move-result-object v2

    if-eqz v2, :cond_2

    goto :goto_0

    :cond_2
    new-instance p0, Landroidx/fragment/app/y;

    invoke-direct {p0, v4}, Landroidx/fragment/app/y;-><init>(Ljava/lang/Throwable;)V

    throw p0
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_2

    :catch_2
    move-exception p0

    new-instance p1, Landroidx/fragment/app/y;

    invoke-direct {p1, p0}, Landroidx/fragment/app/y;-><init>(Ljava/lang/Throwable;)V

    throw p1
.end method

.method public final setInstance(Ljava/lang/Object;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/common/reflection/UserManagerReflection;->instance:Ljava/lang/Object;

    return-void
.end method
