.class public abstract Lk9/a;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ldagger/MembersInjector;


# static fields
.field public static e:I = 0x0

.field public static volatile h:Lj4/d; = null

.field public static volatile i:Lj4/c; = null

.field public static final j:Lk0/i;

.field public static final k:[I

.field public static final l:[I

.field public static m:Lzj/a; = null

.field public static n:Z = false

.field public static o:J

.field public static p:Ljava/lang/reflect/Method;

.field public static q:Ljava/lang/String;

.field public static r:Landroid/content/pm/PackageInfo;


# direct methods
.method static synthetic constructor <clinit>()V
    .locals 3

    new-instance v0, Lk0/i;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Lk0/i;-><init>(I)V

    sput-object v0, Lk9/a;->j:Lk0/i;

    const/4 v0, 0x2

    new-array v0, v0, [I

    fill-array-data v0, :array_0

    sput-object v0, Lk9/a;->k:[I

    const/4 v0, 0x1

    new-array v0, v0, [I

    const/4 v1, 0x0

    const v2, 0x7f040384

    aput v2, v0, v1

    sput-object v0, Lk9/a;->l:[I

    return-void

    :array_0
    .array-data 4
        0x1010000
        0x7f0405f7
    .end array-data
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static final A(Landroid/view/ViewGroup;I)Landroid/view/View;
    .locals 3

    invoke-virtual {p0, p1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_0

    return-object v0

    :cond_0
    new-instance v0, Ljava/lang/IndexOutOfBoundsException;

    const-string v1, "Index: "

    const-string v2, ", Size: "

    invoke-static {v1, p1, v2}, Landroidx/appcompat/widget/b3;->f(Ljava/lang/String;ILjava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/IndexOutOfBoundsException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static final B(Landroid/view/ViewGroup;)Ly0/b1;
    .locals 2

    const-string v0, "<this>"

    invoke-static {p0, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Ly0/b1;

    const/4 v1, 0x0

    invoke-direct {v0, v1, p0}, Ly0/b1;-><init>(ILjava/lang/Object;)V

    return-object v0
.end method

.method public static C(ILandroid/view/View;)I
    .locals 2

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getCanonicalName()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p0, p1}, Lxn/s;->c0(Landroid/content/Context;ILjava/lang/String;)Landroid/util/TypedValue;

    move-result-object p0

    iget p1, p0, Landroid/util/TypedValue;->resourceId:I

    if-eqz p1, :cond_0

    sget-object p0, Ln0/g;->a:Ljava/lang/Object;

    invoke-static {v0, p1}, Lo0/c;->a(Landroid/content/Context;I)I

    move-result p0

    goto :goto_0

    :cond_0
    iget p0, p0, Landroid/util/TypedValue;->data:I

    :goto_0
    return p0
.end method

.method public static D(Landroid/content/Context;II)I
    .locals 0

    invoke-static {p0, p1}, Lxn/s;->a0(Landroid/content/Context;I)Landroid/util/TypedValue;

    move-result-object p1

    if-eqz p1, :cond_1

    iget p2, p1, Landroid/util/TypedValue;->resourceId:I

    if-eqz p2, :cond_0

    sget-object p1, Ln0/g;->a:Ljava/lang/Object;

    invoke-static {p0, p2}, Lo0/c;->a(Landroid/content/Context;I)I

    move-result p0

    goto :goto_0

    :cond_0
    iget p0, p1, Landroid/util/TypedValue;->data:I

    :goto_0
    return p0

    :cond_1
    return p2
.end method

.method public static E(Landroid/content/Context;Landroid/content/res/TypedArray;I)Landroid/content/res/ColorStateList;
    .locals 1

    invoke-virtual {p1, p2}, Landroid/content/res/TypedArray;->hasValue(I)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    invoke-virtual {p1, p2, v0}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {p0, v0}, Ln0/g;->c(Landroid/content/Context;I)Landroid/content/res/ColorStateList;

    move-result-object p0

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    invoke-virtual {p1, p2}, Landroid/content/res/TypedArray;->getColorStateList(I)Landroid/content/res/ColorStateList;

    move-result-object p0

    return-object p0
.end method

.method public static F(Landroid/content/Context;Landroidx/appcompat/widget/x2;I)Landroid/content/res/ColorStateList;
    .locals 1

    invoke-virtual {p1, p2}, Landroidx/appcompat/widget/x2;->l(I)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    invoke-virtual {p1, p2, v0}, Landroidx/appcompat/widget/x2;->i(II)I

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {p0, v0}, Ln0/g;->c(Landroid/content/Context;I)Landroid/content/res/ColorStateList;

    move-result-object p0

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    invoke-virtual {p1, p2}, Landroidx/appcompat/widget/x2;->b(I)Landroid/content/res/ColorStateList;

    move-result-object p0

    return-object p0
.end method

.method public static G(Landroid/content/Context;)I
    .locals 2

    const/4 v0, 0x0

    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p0

    const-string v1, "com.sec.android.diagmonagent"

    invoke-virtual {p0, v1, v0}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object p0

    iget p0, p0, Landroid/content/pm/PackageInfo;->versionCode:I
    :try_end_0
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    return p0

    :catch_0
    const-string p0, "DMA Client is not exist"

    invoke-static {p0}, Lxn/s;->o(Ljava/lang/String;)V

    return v0
.end method

.method public static final H(Landroid/view/ViewGroup;)Ly0/b1;
    .locals 2

    const-string v0, "<this>"

    invoke-static {p0, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Ly0/c1;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Ly0/c1;-><init>(Landroid/view/ViewGroup;Lkotlin/coroutines/Continuation;)V

    new-instance p0, Ly0/b1;

    const/4 v1, 0x4

    invoke-direct {p0, v1, v0}, Ly0/b1;-><init>(ILjava/lang/Object;)V

    return-object p0
.end method

.method public static I(Landroid/content/Context;Landroid/content/res/TypedArray;I)Landroid/graphics/drawable/Drawable;
    .locals 1

    invoke-virtual {p1, p2}, Landroid/content/res/TypedArray;->hasValue(I)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    invoke-virtual {p1, p2, v0}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {p0, v0}, Lk9/c;->E(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object p0

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    invoke-virtual {p1, p2}, Landroid/content/res/TypedArray;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object p0

    return-object p0
.end method

.method public static J()I
    .locals 1

    sget-object v0, Lk9/a;->m:Lzj/a;

    if-nez v0, :cond_0

    const-string v0, "getEdgeArea"

    invoke-static {v0}, Lk9/a;->u0(Ljava/lang/String;)V

    const/4 v0, 0x1

    return v0

    :cond_0
    invoke-interface {v0}, Lzj/a;->getEdgeArea()I

    move-result v0

    return v0
.end method

.method public static K()I
    .locals 4

    const-string v0, "hidden_TYPE_NONE"

    const/4 v1, 0x0

    new-array v2, v1, [Ljava/lang/Class;

    const-string v3, "com.samsung.android.widget.SemHoverPopupWindow"

    invoke-static {v3, v0, v2}, Lk9/c;->D(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    const/4 v2, 0x0

    if-eqz v0, :cond_0

    new-array v3, v1, [Ljava/lang/Object;

    invoke-static {v2, v0, v3}, Lk9/c;->m0(Ljava/lang/Object;Ljava/lang/reflect/Method;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    :cond_0
    instance-of v0, v2, Ljava/lang/Integer;

    if-eqz v0, :cond_1

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v0

    return v0

    :cond_1
    return v1
.end method

.method public static L(Landroid/content/Context;)I
    .locals 2

    invoke-static {p0}, Lh7/c;->a(Landroid/content/Context;)Lh7/c;

    move-result-object v0

    sget-object v1, Lh7/a;->b0:Lh7/a;

    invoke-virtual {v0, p0, v1}, Lh7/c;->j(Landroid/content/Context;Lh7/a;)Ljava/lang/String;

    move-result-object p0

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    :cond_0
    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p0, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string v1, "center"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    const-string v1, "start"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_1

    return v0

    :cond_1
    const p0, 0x800003

    return p0

    :cond_2
    const/16 p0, 0x11

    return p0
.end method

.method public static M(Landroid/content/pm/PackageInfo;)J
    .locals 2

    invoke-static {p0}, Lp0/a;->b(Landroid/content/pm/PackageInfo;)J

    move-result-wide v0

    return-wide v0
.end method

.method public static N(Ljava/io/FileInputStream;)Ljava/lang/String;
    .locals 6

    :try_start_0
    const-string v0, "MD5"

    invoke-static {v0}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v0

    const/16 v1, 0x400

    new-array v2, v1, [B

    :goto_0
    const/4 v3, 0x0

    invoke-virtual {p0, v2, v3, v1}, Ljava/io/InputStream;->read([BII)I

    move-result v4

    if-lez v4, :cond_0

    invoke-virtual {v0, v2, v3, v4}, Ljava/security/MessageDigest;->update([BII)V

    goto :goto_0

    :cond_0
    invoke-virtual {v0}, Ljava/security/MessageDigest;->digest()[B

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuffer;

    invoke-direct {v1}, Ljava/lang/StringBuffer;-><init>()V

    array-length v2, v0

    :goto_1
    if-ge v3, v2, :cond_1

    aget-byte v4, v0, v3

    and-int/lit16 v4, v4, 0xff

    add-int/lit16 v4, v4, 0x100

    const/16 v5, 0x10

    invoke-static {v4, v5}, Ljava/lang/Integer;->toString(II)Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x1

    invoke-virtual {v4, v5}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    :cond_1
    invoke-virtual {v1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :try_start_1
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_3

    :catch_0
    move-exception p0

    invoke-virtual {p0}, Ljava/lang/Throwable;->printStackTrace()V

    goto :goto_3

    :catchall_0
    move-exception v0

    goto :goto_4

    :catch_1
    move-exception v0

    :try_start_2
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :try_start_3
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_2

    goto :goto_2

    :catch_2
    move-exception p0

    invoke-virtual {p0}, Ljava/lang/Throwable;->printStackTrace()V

    :goto_2
    const-string v0, ""

    :goto_3
    return-object v0

    :goto_4
    :try_start_4
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_3

    goto :goto_5

    :catch_3
    move-exception p0

    invoke-virtual {p0}, Ljava/lang/Throwable;->printStackTrace()V

    :goto_5
    throw v0
.end method

.method public static O(Landroid/content/Context;)Ljava/lang/String;
    .locals 1

    sget-object v0, Lk9/a;->q:Ljava/lang/String;

    if-nez v0, :cond_1

    invoke-static {p0}, Lk9/a;->R(Landroid/content/Context;)Landroid/content/pm/PackageInfo;

    move-result-object p0

    if-eqz p0, :cond_0

    iget-object p0, p0, Landroid/content/pm/PackageInfo;->versionName:Ljava/lang/String;

    sput-object p0, Lk9/a;->q:Ljava/lang/String;

    goto :goto_0

    :cond_0
    const-string p0, ""

    sput-object p0, Lk9/a;->q:Ljava/lang/String;

    :cond_1
    :goto_0
    sget-object p0, Lk9/a;->q:Ljava/lang/String;

    return-object p0
.end method

.method public static P(Landroid/content/Context;)I
    .locals 2

    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    const-string v0, "pinned_edge_width"

    invoke-static {p0, v0}, Landroid/provider/Settings$System;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;)I

    move-result p0
    :try_end_0
    .catch Landroid/provider/Settings$SettingNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    return p0

    :catch_0
    move-exception p0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Failed get EdgeWidth "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "SeslDisplayUtils"

    invoke-static {v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    return p0
.end method

.method public static final Q(Lf3/d0;)Lkotlinx/coroutines/CoroutineDispatcher;
    .locals 3

    const-string v0, "<this>"

    invoke-static {p0, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, Lf3/d0;->k:Ljava/util/Map;

    const-string v1, "QueryDispatcher"

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    if-nez v2, :cond_1

    iget-object p0, p0, Lf3/d0;->b:Ljava/util/concurrent/Executor;

    if-eqz p0, :cond_0

    invoke-static {p0}, Lkotlinx/coroutines/ExecutorsKt;->from(Ljava/util/concurrent/Executor;)Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    :cond_0
    const-string p0, "internalQueryExecutor"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0

    :cond_1
    :goto_0
    const-string p0, "null cannot be cast to non-null type kotlinx.coroutines.CoroutineDispatcher"

    invoke-static {v2, p0}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v2, Lkotlinx/coroutines/CoroutineDispatcher;

    return-object v2
.end method

.method public static R(Landroid/content/Context;)Landroid/content/pm/PackageInfo;
    .locals 2

    sget-object v0, Lk9/a;->r:Landroid/content/pm/PackageInfo;

    if-nez v0, :cond_0

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p0

    if-eqz p0, :cond_0

    const/16 v1, 0x1000

    :try_start_0
    invoke-virtual {p0, v0, v1}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object p0

    sput-object p0, Lk9/a;->r:Landroid/content/pm/PackageInfo;
    :try_end_0
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " is not found"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lxn/s;->o(Ljava/lang/String;)V

    :cond_0
    :goto_0
    sget-object p0, Lk9/a;->r:Landroid/content/pm/PackageInfo;

    return-object p0
.end method

.method public static final S(Lf3/d0;)Lkotlinx/coroutines/CoroutineDispatcher;
    .locals 3

    const-string v0, "<this>"

    invoke-static {p0, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, Lf3/d0;->k:Ljava/util/Map;

    const-string v1, "TransactionDispatcher"

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    if-nez v2, :cond_1

    iget-object p0, p0, Lf3/d0;->c:Lf/s0;

    if-eqz p0, :cond_0

    invoke-static {p0}, Lkotlinx/coroutines/ExecutorsKt;->from(Ljava/util/concurrent/Executor;)Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    :cond_0
    const-string p0, "internalTransactionExecutor"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0

    :cond_1
    :goto_0
    const-string p0, "null cannot be cast to non-null type kotlinx.coroutines.CoroutineDispatcher"

    invoke-static {v2, p0}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v2, Lkotlinx/coroutines/CoroutineDispatcher;

    return-object v2
.end method

.method public static T(II)Ljava/text/SimpleDateFormat;
    .locals 5

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Unknown DateFormat style: "

    const/4 v2, 0x3

    const/4 v3, 0x2

    const/4 v4, 0x1

    if-eqz p0, :cond_3

    if-eq p0, v4, :cond_2

    if-eq p0, v3, :cond_1

    if-ne p0, v2, :cond_0

    const-string p0, "M/d/yy"

    goto :goto_0

    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    invoke-static {v1, p0}, Landroid/support/v4/media/e;->l(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1
    const-string p0, "MMM d, yyyy"

    goto :goto_0

    :cond_2
    const-string p0, "MMMM d, yyyy"

    goto :goto_0

    :cond_3
    const-string p0, "EEEE, MMMM d, yyyy"

    :goto_0
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, " "

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-eqz p1, :cond_6

    if-eq p1, v4, :cond_6

    if-eq p1, v3, :cond_5

    if-ne p1, v2, :cond_4

    const-string p0, "h:mm a"

    goto :goto_1

    :cond_4
    new-instance p0, Ljava/lang/IllegalArgumentException;

    invoke-static {v1, p1}, Landroid/support/v4/media/e;->l(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_5
    const-string p0, "h:mm:ss a"

    goto :goto_1

    :cond_6
    const-string p0, "h:mm:ss a z"

    :goto_1
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    new-instance p1, Ljava/text/SimpleDateFormat;

    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-direct {p1, p0, v0}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    return-object p1
.end method

.method public static U(Landroid/content/Intent;)Z
    .locals 2

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    :cond_0
    const-string v1, "isSetupFlow"

    invoke-virtual {p0, v1, v0}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result p0

    return p0
.end method

.method public static V(I)Z
    .locals 4

    if-eqz p0, :cond_0

    invoke-static {p0}, Lr0/a;->f(I)D

    move-result-wide v0

    const-wide/high16 v2, 0x3fe0000000000000L    # 0.5

    cmpl-double p0, v0, v2

    if-lez p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public static W()Z
    .locals 7

    :try_start_0
    sget-object v0, Lk9/a;->p:Ljava/lang/reflect/Method;

    if-nez v0, :cond_0

    invoke-static {}, Landroid/os/Trace;->isEnabled()Z

    move-result v0
    :try_end_0
    .catch Ljava/lang/NoSuchMethodError; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/NoClassDefFoundError; {:try_start_0 .. :try_end_0} :catch_0

    return v0

    :catch_0
    :cond_0
    const-class v0, Landroid/os/Trace;

    const/4 v1, 0x0

    :try_start_1
    sget-object v2, Lk9/a;->p:Ljava/lang/reflect/Method;

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-nez v2, :cond_1

    const-string v2, "TRACE_TAG_APP"

    invoke-virtual {v0, v2}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v2

    invoke-virtual {v2, v4}, Ljava/lang/reflect/Field;->getLong(Ljava/lang/Object;)J

    move-result-wide v5

    sput-wide v5, Lk9/a;->o:J

    const-string v2, "isTagEnabled"

    new-array v5, v3, [Ljava/lang/Class;

    sget-object v6, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    aput-object v6, v5, v1

    invoke-virtual {v0, v2, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    sput-object v0, Lk9/a;->p:Ljava/lang/reflect/Method;

    :cond_1
    sget-object v0, Lk9/a;->p:Ljava/lang/reflect/Method;

    new-array v2, v3, [Ljava/lang/Object;

    sget-wide v5, Lk9/a;->o:J

    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    aput-object v3, v2, v1

    invoke-virtual {v0, v4, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_0

    :catch_1
    move-exception v0

    instance-of v2, v0, Ljava/lang/reflect/InvocationTargetException;

    if-eqz v2, :cond_3

    invoke-virtual {v0}, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;

    move-result-object v0

    instance-of v1, v0, Ljava/lang/RuntimeException;

    if-eqz v1, :cond_2

    check-cast v0, Ljava/lang/RuntimeException;

    throw v0

    :cond_2
    new-instance v1, Ljava/lang/RuntimeException;

    invoke-direct {v1, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw v1

    :cond_3
    const-string v2, "Unable to call isTagEnabled via reflection"

    const-string v3, "Trace"

    invoke-static {v3, v2, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_0
    return v1
.end method

.method public static X(Landroid/content/Context;)Z
    .locals 1

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object p0

    iget p0, p0, Landroid/content/res/Configuration;->fontScale:F

    const v0, 0x3fa66666    # 1.3f

    cmpl-float p0, p0, v0

    if-ltz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public static Y(Landroid/view/View;)Z
    .locals 1

    sget-object v0, Ly0/y0;->a:Ljava/util/WeakHashMap;

    invoke-static {p0}, Ly0/l0;->d(Landroid/view/View;)I

    move-result p0

    const/4 v0, 0x1

    if-ne p0, v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public static Z()Z
    .locals 1

    invoke-static {}, Lk9/a;->J()I

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public static a(F)F
    .locals 4

    const v0, 0x3d25aee6    # 0.04045f

    cmpg-float v0, p0, v0

    if-gtz v0, :cond_0

    const v0, 0x414eb852    # 12.92f

    div-float/2addr p0, v0

    goto :goto_0

    :cond_0
    const v0, 0x3d6147ae    # 0.055f

    add-float/2addr p0, v0

    const v0, 0x3f870a3d    # 1.055f

    div-float/2addr p0, v0

    float-to-double v0, p0

    const-wide v2, 0x4003333340000000L    # 2.4000000953674316

    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v0

    double-to-float p0, v0

    :goto_0
    return p0
.end method

.method public static a0(Landroid/content/Context;)Z
    .locals 3

    new-instance v0, Landroid/util/TypedValue;

    invoke-direct {v0}, Landroid/util/TypedValue;-><init>()V

    invoke-virtual {p0}, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object p0

    const v1, 0x7f04029d

    const/4 v2, 0x1

    invoke-virtual {p0, v1, v0, v2}, Landroid/content/res/Resources$Theme;->resolveAttribute(ILandroid/util/TypedValue;Z)Z

    iget p0, v0, Landroid/util/TypedValue;->data:I

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    :goto_0
    return v2
.end method

.method public static b(F)F
    .locals 4

    const v0, 0x3b4d2e1c    # 0.0031308f

    cmpg-float v0, p0, v0

    if-gtz v0, :cond_0

    const v0, 0x414eb852    # 12.92f

    mul-float/2addr p0, v0

    goto :goto_0

    :cond_0
    float-to-double v0, p0

    const-wide v2, 0x3fdaaaaaa0000000L    # 0.4166666567325592

    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v0

    const-wide v2, 0x3ff0e147a0000000L    # 1.0549999475479126

    mul-double/2addr v0, v2

    const-wide v2, 0x3fac28f5c0000000L    # 0.054999999701976776

    sub-double/2addr v0, v2

    double-to-float p0, v0

    :goto_0
    return p0
.end method

.method public static b0(Landroid/content/Context;)Z
    .locals 3

    const/4 v0, 0x0

    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    const-string v1, "panel_mode"

    invoke-static {p0, v1, v0}, Landroid/provider/Settings$System;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const/4 v1, 0x1

    if-ne p0, v1, :cond_0

    move v0, v1

    :cond_0
    return v0

    :catch_0
    move-exception p0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Failed get panel mode "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v1, "SeslDisplayUtils"

    invoke-static {v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return v0
.end method

.method public static c(Lg0/f;Le0/d;Ljava/util/ArrayList;I)V
    .locals 36

    move-object/from16 v0, p0

    move-object/from16 v10, p1

    move-object/from16 v11, p2

    const/4 v12, 0x2

    if-nez p3, :cond_0

    iget v1, v0, Lg0/f;->y0:I

    iget-object v2, v0, Lg0/f;->B0:[Lg0/b;

    move v14, v1

    move-object v15, v2

    const/16 v16, 0x0

    goto :goto_0

    :cond_0
    iget v1, v0, Lg0/f;->z0:I

    iget-object v2, v0, Lg0/f;->A0:[Lg0/b;

    move v14, v1

    move-object v15, v2

    move/from16 v16, v12

    :goto_0
    const/4 v9, 0x0

    :goto_1
    if-ge v9, v14, :cond_6e

    aget-object v1, v15, v9

    iget-boolean v2, v1, Lg0/b;->q:Z

    const/4 v3, 0x3

    const/16 v8, 0x8

    const/4 v5, 0x1

    iget-object v7, v1, Lg0/b;->a:Lg0/e;

    const/16 v17, 0x0

    if-nez v2, :cond_15

    iget v2, v1, Lg0/b;->l:I

    mul-int/lit8 v6, v2, 0x2

    move-object v13, v7

    move-object/from16 v19, v13

    const/16 v18, 0x0

    :goto_2
    if-nez v18, :cond_10

    iget v4, v1, Lg0/b;->i:I

    add-int/2addr v4, v5

    iput v4, v1, Lg0/b;->i:I

    iget-object v4, v13, Lg0/e;->l0:[Lg0/e;

    aput-object v17, v4, v2

    iget-object v4, v13, Lg0/e;->k0:[Lg0/e;

    aput-object v17, v4, v2

    iget v4, v13, Lg0/e;->f0:I

    iget-object v5, v13, Lg0/e;->P:[Lg0/d;

    if-eq v4, v8, :cond_b

    invoke-virtual {v13, v2}, Lg0/e;->h(I)I

    move-result v4

    aget-object v4, v5, v6

    invoke-virtual {v4}, Lg0/d;->d()I

    add-int/lit8 v4, v6, 0x1

    aget-object v22, v5, v4

    invoke-virtual/range {v22 .. v22}, Lg0/d;->d()I

    aget-object v22, v5, v6

    invoke-virtual/range {v22 .. v22}, Lg0/d;->d()I

    aget-object v4, v5, v4

    invoke-virtual {v4}, Lg0/d;->d()I

    iget-object v4, v1, Lg0/b;->b:Lg0/e;

    if-nez v4, :cond_1

    iput-object v13, v1, Lg0/b;->b:Lg0/e;

    :cond_1
    iput-object v13, v1, Lg0/b;->d:Lg0/e;

    iget-object v4, v13, Lg0/e;->o0:[I

    aget v4, v4, v2

    if-ne v4, v3, :cond_b

    iget-object v8, v13, Lg0/e;->t:[I

    aget v8, v8, v2

    if-eqz v8, :cond_2

    if-eq v8, v3, :cond_2

    if-ne v8, v12, :cond_b

    :cond_2
    iget v12, v1, Lg0/b;->j:I

    const/16 v21, 0x1

    add-int/lit8 v12, v12, 0x1

    iput v12, v1, Lg0/b;->j:I

    iget-object v12, v13, Lg0/e;->j0:[F

    aget v12, v12, v2

    const/16 v20, 0x0

    cmpl-float v23, v12, v20

    if-lez v23, :cond_3

    iget v3, v1, Lg0/b;->k:F

    add-float/2addr v3, v12

    iput v3, v1, Lg0/b;->k:F

    :cond_3
    iget v3, v13, Lg0/e;->f0:I

    move/from16 v24, v9

    const/16 v9, 0x8

    if-eq v3, v9, :cond_5

    const/4 v3, 0x3

    if-ne v4, v3, :cond_5

    if-eqz v8, :cond_4

    if-ne v8, v3, :cond_5

    :cond_4
    const/4 v3, 0x1

    goto :goto_3

    :cond_5
    const/4 v3, 0x0

    :goto_3
    if-eqz v3, :cond_8

    const/4 v3, 0x0

    cmpg-float v4, v12, v3

    if-gez v4, :cond_6

    const/4 v3, 0x1

    iput-boolean v3, v1, Lg0/b;->n:Z

    goto :goto_4

    :cond_6
    const/4 v3, 0x1

    iput-boolean v3, v1, Lg0/b;->o:Z

    :goto_4
    iget-object v3, v1, Lg0/b;->h:Ljava/util/ArrayList;

    if-nez v3, :cond_7

    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    iput-object v3, v1, Lg0/b;->h:Ljava/util/ArrayList;

    :cond_7
    iget-object v3, v1, Lg0/b;->h:Ljava/util/ArrayList;

    invoke-virtual {v3, v13}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_8
    iget-object v3, v1, Lg0/b;->f:Lg0/e;

    if-nez v3, :cond_9

    iput-object v13, v1, Lg0/b;->f:Lg0/e;

    :cond_9
    iget-object v3, v1, Lg0/b;->g:Lg0/e;

    if-eqz v3, :cond_a

    iget-object v3, v3, Lg0/e;->k0:[Lg0/e;

    aput-object v13, v3, v2

    :cond_a
    iput-object v13, v1, Lg0/b;->g:Lg0/e;

    goto :goto_5

    :cond_b
    move/from16 v24, v9

    :goto_5
    move-object/from16 v3, v19

    if-eq v3, v13, :cond_c

    iget-object v3, v3, Lg0/e;->l0:[Lg0/e;

    aput-object v13, v3, v2

    :cond_c
    add-int/lit8 v3, v6, 0x1

    aget-object v3, v5, v3

    iget-object v3, v3, Lg0/d;->f:Lg0/d;

    if-eqz v3, :cond_d

    iget-object v3, v3, Lg0/d;->d:Lg0/e;

    iget-object v4, v3, Lg0/e;->P:[Lg0/d;

    aget-object v4, v4, v6

    iget-object v4, v4, Lg0/d;->f:Lg0/d;

    if-eqz v4, :cond_d

    iget-object v4, v4, Lg0/d;->d:Lg0/e;

    if-eq v4, v13, :cond_e

    :cond_d
    move-object/from16 v3, v17

    :cond_e
    if-eqz v3, :cond_f

    goto :goto_6

    :cond_f
    move-object v3, v13

    const/16 v18, 0x1

    :goto_6
    move-object/from16 v19, v13

    move/from16 v9, v24

    const/4 v5, 0x1

    const/16 v8, 0x8

    const/4 v12, 0x2

    move-object v13, v3

    const/4 v3, 0x3

    goto/16 :goto_2

    :cond_10
    move/from16 v24, v9

    iget-object v3, v1, Lg0/b;->b:Lg0/e;

    if-eqz v3, :cond_11

    iget-object v3, v3, Lg0/e;->P:[Lg0/d;

    aget-object v3, v3, v6

    invoke-virtual {v3}, Lg0/d;->d()I

    :cond_11
    iget-object v3, v1, Lg0/b;->d:Lg0/e;

    if-eqz v3, :cond_12

    add-int/lit8 v6, v6, 0x1

    iget-object v3, v3, Lg0/e;->P:[Lg0/d;

    aget-object v3, v3, v6

    invoke-virtual {v3}, Lg0/d;->d()I

    :cond_12
    iput-object v13, v1, Lg0/b;->c:Lg0/e;

    if-nez v2, :cond_13

    iget-boolean v2, v1, Lg0/b;->m:Z

    if-eqz v2, :cond_13

    iput-object v13, v1, Lg0/b;->e:Lg0/e;

    goto :goto_7

    :cond_13
    iput-object v7, v1, Lg0/b;->e:Lg0/e;

    :goto_7
    iget-boolean v2, v1, Lg0/b;->o:Z

    if-eqz v2, :cond_14

    iget-boolean v2, v1, Lg0/b;->n:Z

    if-eqz v2, :cond_14

    const/4 v2, 0x1

    goto :goto_8

    :cond_14
    const/4 v2, 0x0

    :goto_8
    iput-boolean v2, v1, Lg0/b;->p:Z

    const/4 v2, 0x1

    goto :goto_9

    :cond_15
    move/from16 v24, v9

    move v2, v5

    :goto_9
    iput-boolean v2, v1, Lg0/b;->q:Z

    if-eqz v11, :cond_17

    invoke-virtual {v11, v7}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_16

    goto :goto_a

    :cond_16
    move/from16 v30, v14

    move-object/from16 v31, v15

    move/from16 v22, v24

    goto/16 :goto_48

    :cond_17
    :goto_a
    iget-object v12, v1, Lg0/b;->c:Lg0/e;

    iget-object v13, v1, Lg0/b;->b:Lg0/e;

    iget-object v9, v1, Lg0/b;->d:Lg0/e;

    iget-object v2, v1, Lg0/b;->e:Lg0/e;

    iget v3, v1, Lg0/b;->k:F

    iget-object v4, v0, Lg0/e;->o0:[I

    aget v4, v4, p3

    const/4 v8, 0x2

    if-ne v4, v8, :cond_18

    const/4 v4, 0x1

    goto :goto_b

    :cond_18
    const/4 v4, 0x0

    :goto_b
    if-nez p3, :cond_1c

    iget v5, v2, Lg0/e;->h0:I

    const/4 v6, 0x1

    if-nez v5, :cond_19

    const/16 v21, 0x1

    goto :goto_c

    :cond_19
    const/16 v21, 0x0

    :goto_c
    if-ne v5, v6, :cond_1a

    move/from16 v18, v6

    goto :goto_d

    :cond_1a
    const/16 v18, 0x0

    :goto_d
    if-ne v5, v8, :cond_1b

    move/from16 v5, v21

    goto :goto_10

    :cond_1b
    move/from16 v5, v21

    goto :goto_11

    :cond_1c
    const/4 v6, 0x1

    iget v5, v2, Lg0/e;->i0:I

    if-nez v5, :cond_1d

    move/from16 v18, v6

    goto :goto_e

    :cond_1d
    const/16 v18, 0x0

    :goto_e
    if-ne v5, v6, :cond_1e

    const/4 v6, 0x1

    goto :goto_f

    :cond_1e
    const/4 v6, 0x0

    :goto_f
    if-ne v5, v8, :cond_1f

    move/from16 v5, v18

    move/from16 v18, v6

    :goto_10
    move/from16 v19, v18

    move/from16 v18, v5

    const/4 v5, 0x1

    goto :goto_12

    :cond_1f
    move/from16 v5, v18

    move/from16 v18, v6

    :goto_11
    move/from16 v19, v18

    move/from16 v18, v5

    const/4 v5, 0x0

    :goto_12
    move/from16 v25, v3

    move-object v8, v7

    const/4 v6, 0x0

    :goto_13
    iget-object v3, v0, Lg0/e;->P:[Lg0/d;

    if-nez v6, :cond_2d

    move/from16 v28, v6

    iget-object v6, v8, Lg0/e;->P:[Lg0/d;

    aget-object v6, v6, v16

    if-eqz v5, :cond_20

    const/16 v27, 0x1

    goto :goto_14

    :cond_20
    const/16 v27, 0x4

    :goto_14
    invoke-virtual {v6}, Lg0/d;->d()I

    move-result v29

    iget-object v11, v8, Lg0/e;->o0:[I

    move/from16 v30, v14

    aget v14, v11, p3

    move-object/from16 v31, v15

    const/4 v15, 0x3

    if-ne v14, v15, :cond_21

    iget-object v14, v8, Lg0/e;->t:[I

    aget v14, v14, p3

    if-nez v14, :cond_21

    const/4 v14, 0x1

    goto :goto_15

    :cond_21
    const/4 v14, 0x0

    :goto_15
    iget-object v15, v6, Lg0/d;->f:Lg0/d;

    if-eqz v15, :cond_22

    if-eq v8, v7, :cond_22

    invoke-virtual {v15}, Lg0/d;->d()I

    move-result v15

    add-int v29, v15, v29

    :cond_22
    move/from16 v15, v29

    if-eqz v5, :cond_23

    if-eq v8, v7, :cond_23

    if-eq v8, v13, :cond_23

    move-object/from16 v29, v2

    const/16 v27, 0x8

    goto :goto_16

    :cond_23
    move-object/from16 v29, v2

    :goto_16
    iget-object v2, v6, Lg0/d;->f:Lg0/d;

    if-eqz v2, :cond_27

    if-ne v8, v13, :cond_24

    move-object/from16 v32, v7

    iget-object v7, v6, Lg0/d;->i:Le0/i;

    iget-object v2, v2, Lg0/d;->i:Le0/i;

    move-object/from16 v33, v1

    const/4 v1, 0x6

    invoke-virtual {v10, v7, v2, v15, v1}, Le0/d;->f(Le0/i;Le0/i;II)V

    goto :goto_17

    :cond_24
    move-object/from16 v33, v1

    move-object/from16 v32, v7

    iget-object v1, v6, Lg0/d;->i:Le0/i;

    iget-object v2, v2, Lg0/d;->i:Le0/i;

    const/16 v7, 0x8

    invoke-virtual {v10, v1, v2, v15, v7}, Le0/d;->f(Le0/i;Le0/i;II)V

    :goto_17
    if-eqz v14, :cond_25

    if-nez v5, :cond_25

    const/16 v27, 0x5

    :cond_25
    if-ne v8, v13, :cond_26

    if-eqz v5, :cond_26

    iget-object v1, v8, Lg0/e;->R:[Z

    aget-boolean v1, v1, p3

    if-eqz v1, :cond_26

    const/4 v1, 0x5

    goto :goto_18

    :cond_26
    move/from16 v1, v27

    :goto_18
    iget-object v2, v6, Lg0/d;->i:Le0/i;

    iget-object v6, v6, Lg0/d;->f:Lg0/d;

    iget-object v6, v6, Lg0/d;->i:Le0/i;

    invoke-virtual {v10, v2, v6, v15, v1}, Le0/d;->e(Le0/i;Le0/i;II)V

    goto :goto_19

    :cond_27
    move-object/from16 v33, v1

    move-object/from16 v32, v7

    :goto_19
    iget-object v1, v8, Lg0/e;->P:[Lg0/d;

    if-eqz v4, :cond_29

    iget v2, v8, Lg0/e;->f0:I

    const/16 v6, 0x8

    if-eq v2, v6, :cond_28

    aget v2, v11, p3

    const/4 v6, 0x3

    if-ne v2, v6, :cond_28

    add-int/lit8 v2, v16, 0x1

    aget-object v2, v1, v2

    iget-object v2, v2, Lg0/d;->i:Le0/i;

    aget-object v6, v1, v16

    iget-object v6, v6, Lg0/d;->i:Le0/i;

    const/4 v7, 0x5

    const/4 v11, 0x0

    invoke-virtual {v10, v2, v6, v11, v7}, Le0/d;->f(Le0/i;Le0/i;II)V

    goto :goto_1a

    :cond_28
    const/4 v11, 0x0

    :goto_1a
    aget-object v2, v1, v16

    iget-object v2, v2, Lg0/d;->i:Le0/i;

    aget-object v3, v3, v16

    iget-object v3, v3, Lg0/d;->i:Le0/i;

    const/16 v6, 0x8

    invoke-virtual {v10, v2, v3, v11, v6}, Le0/d;->f(Le0/i;Le0/i;II)V

    :cond_29
    add-int/lit8 v2, v16, 0x1

    aget-object v1, v1, v2

    iget-object v1, v1, Lg0/d;->f:Lg0/d;

    if-eqz v1, :cond_2a

    iget-object v1, v1, Lg0/d;->d:Lg0/e;

    iget-object v2, v1, Lg0/e;->P:[Lg0/d;

    aget-object v2, v2, v16

    iget-object v2, v2, Lg0/d;->f:Lg0/d;

    if-eqz v2, :cond_2a

    iget-object v2, v2, Lg0/d;->d:Lg0/e;

    if-eq v2, v8, :cond_2b

    :cond_2a
    move-object/from16 v1, v17

    :cond_2b
    if-eqz v1, :cond_2c

    move-object v8, v1

    move/from16 v6, v28

    goto :goto_1b

    :cond_2c
    const/4 v6, 0x1

    :goto_1b
    move-object/from16 v11, p2

    move-object/from16 v2, v29

    move/from16 v14, v30

    move-object/from16 v15, v31

    move-object/from16 v7, v32

    move-object/from16 v1, v33

    goto/16 :goto_13

    :cond_2d
    move-object/from16 v33, v1

    move-object/from16 v29, v2

    move-object/from16 v32, v7

    move/from16 v30, v14

    move-object/from16 v31, v15

    if-eqz v9, :cond_31

    iget-object v1, v12, Lg0/e;->P:[Lg0/d;

    add-int/lit8 v2, v16, 0x1

    aget-object v1, v1, v2

    iget-object v1, v1, Lg0/d;->f:Lg0/d;

    if-eqz v1, :cond_31

    iget-object v1, v9, Lg0/e;->P:[Lg0/d;

    aget-object v1, v1, v2

    iget-object v6, v9, Lg0/e;->o0:[I

    aget v6, v6, p3

    const/4 v7, 0x3

    if-ne v6, v7, :cond_2e

    iget-object v6, v9, Lg0/e;->t:[I

    aget v6, v6, p3

    if-nez v6, :cond_2e

    const/4 v6, 0x1

    goto :goto_1c

    :cond_2e
    const/4 v6, 0x0

    :goto_1c
    if-eqz v6, :cond_2f

    if-nez v5, :cond_2f

    iget-object v6, v1, Lg0/d;->f:Lg0/d;

    iget-object v7, v6, Lg0/d;->d:Lg0/e;

    if-ne v7, v0, :cond_2f

    iget-object v7, v1, Lg0/d;->i:Le0/i;

    iget-object v6, v6, Lg0/d;->i:Le0/i;

    invoke-virtual {v1}, Lg0/d;->d()I

    move-result v8

    neg-int v8, v8

    const/4 v11, 0x5

    invoke-virtual {v10, v7, v6, v8, v11}, Le0/d;->e(Le0/i;Le0/i;II)V

    goto :goto_1d

    :cond_2f
    const/4 v11, 0x5

    if-eqz v5, :cond_30

    iget-object v6, v1, Lg0/d;->f:Lg0/d;

    iget-object v7, v6, Lg0/d;->d:Lg0/e;

    if-ne v7, v0, :cond_30

    iget-object v7, v1, Lg0/d;->i:Le0/i;

    iget-object v6, v6, Lg0/d;->i:Le0/i;

    invoke-virtual {v1}, Lg0/d;->d()I

    move-result v8

    neg-int v8, v8

    const/4 v14, 0x4

    invoke-virtual {v10, v7, v6, v8, v14}, Le0/d;->e(Le0/i;Le0/i;II)V

    :cond_30
    :goto_1d
    iget-object v6, v1, Lg0/d;->i:Le0/i;

    iget-object v7, v12, Lg0/e;->P:[Lg0/d;

    aget-object v2, v7, v2

    iget-object v2, v2, Lg0/d;->f:Lg0/d;

    iget-object v2, v2, Lg0/d;->i:Le0/i;

    invoke-virtual {v1}, Lg0/d;->d()I

    move-result v1

    neg-int v1, v1

    const/4 v7, 0x6

    invoke-virtual {v10, v6, v2, v1, v7}, Le0/d;->g(Le0/i;Le0/i;II)V

    goto :goto_1e

    :cond_31
    const/4 v11, 0x5

    :goto_1e
    if-eqz v4, :cond_32

    add-int/lit8 v1, v16, 0x1

    aget-object v2, v3, v1

    iget-object v2, v2, Lg0/d;->i:Le0/i;

    iget-object v3, v12, Lg0/e;->P:[Lg0/d;

    aget-object v1, v3, v1

    iget-object v3, v1, Lg0/d;->i:Le0/i;

    invoke-virtual {v1}, Lg0/d;->d()I

    move-result v1

    const/16 v4, 0x8

    invoke-virtual {v10, v2, v3, v1, v4}, Le0/d;->f(Le0/i;Le0/i;II)V

    :cond_32
    move-object/from16 v1, v33

    iget-object v2, v1, Lg0/b;->h:Ljava/util/ArrayList;

    if-eqz v2, :cond_3c

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v3

    const/4 v4, 0x1

    if-le v3, v4, :cond_3c

    iget-boolean v6, v1, Lg0/b;->n:Z

    if-eqz v6, :cond_33

    iget-boolean v6, v1, Lg0/b;->p:Z

    if-nez v6, :cond_33

    iget v6, v1, Lg0/b;->j:I

    int-to-float v6, v6

    goto :goto_1f

    :cond_33
    move/from16 v6, v25

    :goto_1f
    move-object/from16 v14, v17

    const/4 v7, 0x0

    const/4 v8, 0x0

    :goto_20
    if-ge v7, v3, :cond_3c

    invoke-virtual {v2, v7}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Lg0/e;

    iget-object v4, v15, Lg0/e;->j0:[F

    aget v4, v4, p3

    const/16 v20, 0x0

    cmpg-float v23, v4, v20

    iget-object v11, v15, Lg0/e;->P:[Lg0/d;

    if-gez v23, :cond_35

    iget-boolean v4, v1, Lg0/b;->p:Z

    if-eqz v4, :cond_34

    add-int/lit8 v4, v16, 0x1

    aget-object v4, v11, v4

    iget-object v4, v4, Lg0/d;->i:Le0/i;

    aget-object v11, v11, v16

    iget-object v11, v11, Lg0/d;->i:Le0/i;

    const/4 v0, 0x0

    const/4 v15, 0x4

    invoke-virtual {v10, v4, v11, v0, v15}, Le0/d;->e(Le0/i;Le0/i;II)V

    goto :goto_22

    :cond_34
    const/4 v0, 0x4

    const/high16 v4, 0x3f800000    # 1.0f

    goto :goto_21

    :cond_35
    const/4 v0, 0x4

    :goto_21
    const/16 v20, 0x0

    cmpl-float v23, v4, v20

    if-nez v23, :cond_36

    add-int/lit8 v4, v16, 0x1

    aget-object v4, v11, v4

    iget-object v4, v4, Lg0/d;->i:Le0/i;

    aget-object v11, v11, v16

    iget-object v11, v11, Lg0/d;->i:Le0/i;

    const/4 v0, 0x0

    const/16 v15, 0x8

    invoke-virtual {v10, v4, v11, v0, v15}, Le0/d;->e(Le0/i;Le0/i;II)V

    :goto_22
    move-object/from16 v28, v2

    move/from16 v26, v3

    const/16 v20, 0x0

    goto/16 :goto_27

    :cond_36
    const/4 v0, 0x0

    if-eqz v14, :cond_3b

    iget-object v14, v14, Lg0/e;->P:[Lg0/d;

    aget-object v0, v14, v16

    iget-object v0, v0, Lg0/d;->i:Le0/i;

    add-int/lit8 v26, v16, 0x1

    aget-object v14, v14, v26

    iget-object v14, v14, Lg0/d;->i:Le0/i;

    move-object/from16 v28, v2

    aget-object v2, v11, v16

    iget-object v2, v2, Lg0/d;->i:Le0/i;

    aget-object v11, v11, v26

    iget-object v11, v11, Lg0/d;->i:Le0/i;

    move/from16 v26, v3

    invoke-virtual/range {p1 .. p1}, Le0/d;->l()Le0/c;

    move-result-object v3

    move-object/from16 v33, v15

    const/4 v15, 0x0

    iput v15, v3, Le0/c;->b:F

    cmpl-float v20, v6, v15

    const/high16 v15, -0x40800000    # -1.0f

    if-eqz v20, :cond_3a

    cmpl-float v20, v8, v4

    if-nez v20, :cond_37

    goto :goto_24

    :cond_37
    const/16 v20, 0x0

    cmpl-float v34, v8, v20

    if-nez v34, :cond_38

    iget-object v2, v3, Le0/c;->d:Le0/b;

    const/high16 v8, 0x3f800000    # 1.0f

    invoke-interface {v2, v0, v8}, Le0/b;->c(Le0/i;F)V

    iget-object v0, v3, Le0/c;->d:Le0/b;

    invoke-interface {v0, v14, v15}, Le0/b;->c(Le0/i;F)V

    goto :goto_23

    :cond_38
    const/high16 v15, 0x3f800000    # 1.0f

    if-nez v23, :cond_39

    iget-object v0, v3, Le0/c;->d:Le0/b;

    invoke-interface {v0, v2, v15}, Le0/b;->c(Le0/i;F)V

    iget-object v0, v3, Le0/c;->d:Le0/b;

    const/high16 v2, -0x40800000    # -1.0f

    invoke-interface {v0, v11, v2}, Le0/b;->c(Le0/i;F)V

    :goto_23
    move/from16 v23, v4

    goto :goto_25

    :cond_39
    div-float/2addr v8, v6

    div-float v23, v4, v6

    div-float v8, v8, v23

    move/from16 v23, v4

    iget-object v4, v3, Le0/c;->d:Le0/b;

    invoke-interface {v4, v0, v15}, Le0/b;->c(Le0/i;F)V

    iget-object v0, v3, Le0/c;->d:Le0/b;

    const/high16 v4, -0x40800000    # -1.0f

    invoke-interface {v0, v14, v4}, Le0/b;->c(Le0/i;F)V

    iget-object v0, v3, Le0/c;->d:Le0/b;

    invoke-interface {v0, v11, v8}, Le0/b;->c(Le0/i;F)V

    iget-object v0, v3, Le0/c;->d:Le0/b;

    neg-float v4, v8

    invoke-interface {v0, v2, v4}, Le0/b;->c(Le0/i;F)V

    goto :goto_25

    :cond_3a
    :goto_24
    move/from16 v23, v4

    move v4, v15

    const/high16 v15, 0x3f800000    # 1.0f

    const/16 v20, 0x0

    iget-object v8, v3, Le0/c;->d:Le0/b;

    invoke-interface {v8, v0, v15}, Le0/b;->c(Le0/i;F)V

    iget-object v0, v3, Le0/c;->d:Le0/b;

    invoke-interface {v0, v14, v4}, Le0/b;->c(Le0/i;F)V

    iget-object v0, v3, Le0/c;->d:Le0/b;

    invoke-interface {v0, v11, v15}, Le0/b;->c(Le0/i;F)V

    iget-object v0, v3, Le0/c;->d:Le0/b;

    invoke-interface {v0, v2, v4}, Le0/b;->c(Le0/i;F)V

    :goto_25
    invoke-virtual {v10, v3}, Le0/d;->c(Le0/c;)V

    goto :goto_26

    :cond_3b
    move-object/from16 v28, v2

    move/from16 v26, v3

    move/from16 v23, v4

    move-object/from16 v33, v15

    const/16 v20, 0x0

    :goto_26
    move/from16 v8, v23

    move-object/from16 v14, v33

    :goto_27
    add-int/lit8 v7, v7, 0x1

    move/from16 v3, v26

    move-object/from16 v2, v28

    const/4 v4, 0x1

    const/4 v11, 0x5

    move-object/from16 v0, p0

    goto/16 :goto_20

    :cond_3c
    if-eqz v13, :cond_43

    if-eq v13, v9, :cond_3d

    if-eqz v5, :cond_43

    :cond_3d
    move-object/from16 v0, v32

    iget-object v0, v0, Lg0/e;->P:[Lg0/d;

    aget-object v0, v0, v16

    iget-object v1, v12, Lg0/e;->P:[Lg0/d;

    add-int/lit8 v2, v16, 0x1

    aget-object v1, v1, v2

    iget-object v0, v0, Lg0/d;->f:Lg0/d;

    if-eqz v0, :cond_3e

    iget-object v0, v0, Lg0/d;->i:Le0/i;

    move-object v3, v0

    goto :goto_28

    :cond_3e
    move-object/from16 v3, v17

    :goto_28
    iget-object v0, v1, Lg0/d;->f:Lg0/d;

    if-eqz v0, :cond_3f

    iget-object v0, v0, Lg0/d;->i:Le0/i;

    move-object v6, v0

    goto :goto_29

    :cond_3f
    move-object/from16 v6, v17

    :goto_29
    iget-object v0, v13, Lg0/e;->P:[Lg0/d;

    aget-object v0, v0, v16

    if-eqz v9, :cond_40

    iget-object v1, v9, Lg0/e;->P:[Lg0/d;

    aget-object v1, v1, v2

    :cond_40
    if-eqz v3, :cond_42

    if-eqz v6, :cond_42

    if-nez p3, :cond_41

    move-object/from16 v2, v29

    iget v2, v2, Lg0/e;->c0:F

    goto :goto_2a

    :cond_41
    move-object/from16 v2, v29

    iget v2, v2, Lg0/e;->d0:F

    :goto_2a
    move v5, v2

    invoke-virtual {v0}, Lg0/d;->d()I

    move-result v4

    invoke-virtual {v1}, Lg0/d;->d()I

    move-result v8

    iget-object v2, v0, Lg0/d;->i:Le0/i;

    iget-object v7, v1, Lg0/d;->i:Le0/i;

    const/4 v0, 0x7

    move-object/from16 v1, p1

    const/4 v11, 0x2

    move-object v14, v9

    move/from16 v15, v24

    move v9, v0

    invoke-virtual/range {v1 .. v9}, Le0/d;->b(Le0/i;Le0/i;IFLe0/i;Le0/i;II)V

    goto/16 :goto_42

    :cond_42
    move-object v14, v9

    move/from16 v15, v24

    const/4 v11, 0x2

    goto/16 :goto_42

    :cond_43
    move-object v14, v9

    move/from16 v15, v24

    move-object/from16 v0, v32

    const/4 v11, 0x2

    if-eqz v18, :cond_54

    if-eqz v13, :cond_54

    iget v2, v1, Lg0/b;->j:I

    if-lez v2, :cond_44

    iget v1, v1, Lg0/b;->i:I

    if-ne v1, v2, :cond_44

    const/16 v21, 0x1

    goto :goto_2b

    :cond_44
    const/16 v21, 0x0

    :goto_2b
    move-object v8, v13

    move-object v9, v8

    :goto_2c
    if-eqz v9, :cond_64

    iget-object v1, v9, Lg0/e;->l0:[Lg0/e;

    aget-object v1, v1, p3

    move-object v7, v1

    :goto_2d
    if-eqz v7, :cond_45

    iget v1, v7, Lg0/e;->f0:I

    const/16 v6, 0x8

    if-ne v1, v6, :cond_46

    iget-object v1, v7, Lg0/e;->l0:[Lg0/e;

    aget-object v7, v1, p3

    goto :goto_2d

    :cond_45
    const/16 v6, 0x8

    :cond_46
    if-nez v7, :cond_48

    if-ne v9, v14, :cond_47

    goto :goto_2e

    :cond_47
    move-object v11, v0

    move-object/from16 v20, v7

    move-object/from16 v22, v8

    move-object v0, v9

    goto/16 :goto_33

    :cond_48
    :goto_2e
    iget-object v1, v9, Lg0/e;->P:[Lg0/d;

    aget-object v2, v1, v16

    iget-object v3, v2, Lg0/d;->i:Le0/i;

    iget-object v4, v2, Lg0/d;->f:Lg0/d;

    if-eqz v4, :cond_49

    iget-object v4, v4, Lg0/d;->i:Le0/i;

    goto :goto_2f

    :cond_49
    move-object/from16 v4, v17

    :goto_2f
    if-eq v8, v9, :cond_4a

    iget-object v4, v8, Lg0/e;->P:[Lg0/d;

    add-int/lit8 v5, v16, 0x1

    aget-object v4, v4, v5

    iget-object v4, v4, Lg0/d;->i:Le0/i;

    goto :goto_30

    :cond_4a
    if-ne v9, v13, :cond_4c

    iget-object v4, v0, Lg0/e;->P:[Lg0/d;

    aget-object v4, v4, v16

    iget-object v4, v4, Lg0/d;->f:Lg0/d;

    if-eqz v4, :cond_4b

    iget-object v4, v4, Lg0/d;->i:Le0/i;

    goto :goto_30

    :cond_4b
    move-object/from16 v4, v17

    :cond_4c
    :goto_30
    invoke-virtual {v2}, Lg0/d;->d()I

    move-result v2

    add-int/lit8 v5, v16, 0x1

    aget-object v20, v1, v5

    invoke-virtual/range {v20 .. v20}, Lg0/d;->d()I

    move-result v20

    if-eqz v7, :cond_4d

    iget-object v6, v7, Lg0/e;->P:[Lg0/d;

    aget-object v6, v6, v16

    iget-object v11, v6, Lg0/d;->i:Le0/i;

    goto :goto_31

    :cond_4d
    iget-object v6, v12, Lg0/e;->P:[Lg0/d;

    aget-object v6, v6, v5

    iget-object v6, v6, Lg0/d;->f:Lg0/d;

    if-eqz v6, :cond_4e

    iget-object v11, v6, Lg0/d;->i:Le0/i;

    goto :goto_31

    :cond_4e
    move-object/from16 v11, v17

    :goto_31
    aget-object v1, v1, v5

    iget-object v1, v1, Lg0/d;->i:Le0/i;

    if-eqz v6, :cond_4f

    invoke-virtual {v6}, Lg0/d;->d()I

    move-result v6

    add-int v20, v6, v20

    :cond_4f
    iget-object v6, v8, Lg0/e;->P:[Lg0/d;

    aget-object v6, v6, v5

    invoke-virtual {v6}, Lg0/d;->d()I

    move-result v6

    add-int/2addr v6, v2

    if-eqz v3, :cond_47

    if-eqz v4, :cond_47

    if-eqz v11, :cond_47

    if-eqz v1, :cond_47

    if-ne v9, v13, :cond_50

    iget-object v2, v13, Lg0/e;->P:[Lg0/d;

    aget-object v2, v2, v16

    invoke-virtual {v2}, Lg0/d;->d()I

    move-result v2

    move v6, v2

    :cond_50
    if-ne v9, v14, :cond_51

    iget-object v2, v14, Lg0/e;->P:[Lg0/d;

    aget-object v2, v2, v5

    invoke-virtual {v2}, Lg0/d;->d()I

    move-result v2

    move/from16 v20, v2

    :cond_51
    if-eqz v21, :cond_52

    const/16 v23, 0x8

    goto :goto_32

    :cond_52
    const/16 v23, 0x5

    :goto_32
    const/high16 v5, 0x3f000000    # 0.5f

    move-object/from16 v24, v1

    move-object/from16 v1, p1

    move-object v2, v3

    move-object v3, v4

    move v4, v6

    const/16 v22, 0x8

    move-object v6, v11

    move-object v11, v0

    move-object v0, v7

    move-object/from16 v7, v24

    move-object/from16 v22, v8

    move/from16 v8, v20

    move-object/from16 v20, v0

    move-object v0, v9

    move/from16 v9, v23

    invoke-virtual/range {v1 .. v9}, Le0/d;->b(Le0/i;Le0/i;IFLe0/i;Le0/i;II)V

    :goto_33
    iget v1, v0, Lg0/e;->f0:I

    const/16 v9, 0x8

    if-eq v1, v9, :cond_53

    move-object v8, v0

    goto :goto_34

    :cond_53
    move-object/from16 v8, v22

    :goto_34
    move-object v0, v11

    move-object/from16 v9, v20

    const/4 v11, 0x2

    goto/16 :goto_2c

    :cond_54
    move-object v11, v0

    const/16 v9, 0x8

    if-eqz v19, :cond_64

    if-eqz v13, :cond_64

    iget v0, v1, Lg0/b;->j:I

    if-lez v0, :cond_55

    iget v1, v1, Lg0/b;->i:I

    if-ne v1, v0, :cond_55

    const/16 v21, 0x1

    goto :goto_35

    :cond_55
    const/16 v21, 0x0

    :goto_35
    move-object v0, v13

    move-object v8, v0

    :goto_36
    if-eqz v0, :cond_60

    iget-object v1, v0, Lg0/e;->l0:[Lg0/e;

    aget-object v1, v1, p3

    :goto_37
    if-eqz v1, :cond_56

    iget v2, v1, Lg0/e;->f0:I

    if-ne v2, v9, :cond_56

    iget-object v1, v1, Lg0/e;->l0:[Lg0/e;

    aget-object v1, v1, p3

    goto :goto_37

    :cond_56
    if-eq v0, v13, :cond_5e

    if-eq v0, v14, :cond_5e

    if-eqz v1, :cond_5e

    if-ne v1, v14, :cond_57

    move-object/from16 v7, v17

    goto :goto_38

    :cond_57
    move-object v7, v1

    :goto_38
    iget-object v1, v0, Lg0/e;->P:[Lg0/d;

    aget-object v2, v1, v16

    iget-object v3, v2, Lg0/d;->i:Le0/i;

    iget-object v4, v8, Lg0/e;->P:[Lg0/d;

    add-int/lit8 v5, v16, 0x1

    aget-object v4, v4, v5

    iget-object v4, v4, Lg0/d;->i:Le0/i;

    invoke-virtual {v2}, Lg0/d;->d()I

    move-result v2

    aget-object v6, v1, v5

    invoke-virtual {v6}, Lg0/d;->d()I

    move-result v6

    if-eqz v7, :cond_59

    iget-object v1, v7, Lg0/e;->P:[Lg0/d;

    aget-object v1, v1, v16

    iget-object v9, v1, Lg0/d;->i:Le0/i;

    move-object/from16 v20, v7

    iget-object v7, v1, Lg0/d;->f:Lg0/d;

    if-eqz v7, :cond_58

    iget-object v7, v7, Lg0/d;->i:Le0/i;

    goto :goto_3a

    :cond_58
    move-object/from16 v7, v17

    goto :goto_3a

    :cond_59
    move-object/from16 v20, v7

    iget-object v7, v14, Lg0/e;->P:[Lg0/d;

    aget-object v7, v7, v16

    if-eqz v7, :cond_5a

    iget-object v9, v7, Lg0/d;->i:Le0/i;

    goto :goto_39

    :cond_5a
    move-object/from16 v9, v17

    :goto_39
    aget-object v1, v1, v5

    iget-object v1, v1, Lg0/d;->i:Le0/i;

    move-object/from16 v35, v7

    move-object v7, v1

    move-object/from16 v1, v35

    :goto_3a
    if-eqz v1, :cond_5b

    invoke-virtual {v1}, Lg0/d;->d()I

    move-result v1

    add-int/2addr v1, v6

    move/from16 v22, v1

    goto :goto_3b

    :cond_5b
    move/from16 v22, v6

    :goto_3b
    iget-object v1, v8, Lg0/e;->P:[Lg0/d;

    aget-object v1, v1, v5

    invoke-virtual {v1}, Lg0/d;->d()I

    move-result v1

    add-int v5, v1, v2

    if-eqz v21, :cond_5c

    const/16 v23, 0x8

    goto :goto_3c

    :cond_5c
    const/16 v23, 0x4

    :goto_3c
    if-eqz v3, :cond_5d

    if-eqz v4, :cond_5d

    if-eqz v9, :cond_5d

    if-eqz v7, :cond_5d

    const/high16 v6, 0x3f000000    # 0.5f

    move-object/from16 v1, p1

    move-object v2, v3

    const/16 v24, 0x4

    move-object v3, v4

    move v4, v5

    move v5, v6

    move-object v6, v9

    move-object/from16 v25, v8

    move/from16 v8, v22

    move/from16 v22, v15

    const/16 v15, 0x8

    move/from16 v9, v23

    invoke-virtual/range {v1 .. v9}, Le0/d;->b(Le0/i;Le0/i;IFLe0/i;Le0/i;II)V

    goto :goto_3d

    :cond_5d
    move-object/from16 v25, v8

    move/from16 v22, v15

    const/16 v15, 0x8

    const/16 v24, 0x4

    :goto_3d
    move-object/from16 v1, v20

    goto :goto_3e

    :cond_5e
    move-object/from16 v25, v8

    move/from16 v22, v15

    const/16 v24, 0x4

    move v15, v9

    :goto_3e
    iget v2, v0, Lg0/e;->f0:I

    if-eq v2, v15, :cond_5f

    move-object v8, v0

    goto :goto_3f

    :cond_5f
    move-object/from16 v8, v25

    :goto_3f
    move-object v0, v1

    move v9, v15

    move/from16 v15, v22

    goto/16 :goto_36

    :cond_60
    move/from16 v22, v15

    iget-object v0, v13, Lg0/e;->P:[Lg0/d;

    aget-object v0, v0, v16

    iget-object v1, v11, Lg0/e;->P:[Lg0/d;

    aget-object v1, v1, v16

    iget-object v1, v1, Lg0/d;->f:Lg0/d;

    iget-object v2, v14, Lg0/e;->P:[Lg0/d;

    add-int/lit8 v3, v16, 0x1

    aget-object v11, v2, v3

    iget-object v2, v12, Lg0/e;->P:[Lg0/d;

    aget-object v2, v2, v3

    iget-object v15, v2, Lg0/d;->f:Lg0/d;

    if-eqz v1, :cond_63

    if-eq v13, v14, :cond_61

    iget-object v2, v0, Lg0/d;->i:Le0/i;

    iget-object v1, v1, Lg0/d;->i:Le0/i;

    invoke-virtual {v0}, Lg0/d;->d()I

    move-result v0

    const/4 v9, 0x5

    invoke-virtual {v10, v2, v1, v0, v9}, Le0/d;->e(Le0/i;Le0/i;II)V

    goto :goto_40

    :cond_61
    const/4 v9, 0x5

    if-eqz v15, :cond_62

    iget-object v2, v0, Lg0/d;->i:Le0/i;

    iget-object v3, v1, Lg0/d;->i:Le0/i;

    invoke-virtual {v0}, Lg0/d;->d()I

    move-result v4

    const/high16 v5, 0x3f000000    # 0.5f

    iget-object v6, v11, Lg0/d;->i:Le0/i;

    iget-object v7, v15, Lg0/d;->i:Le0/i;

    invoke-virtual {v11}, Lg0/d;->d()I

    move-result v8

    const/4 v0, 0x5

    move-object/from16 v1, p1

    move-object/from16 v20, v12

    move v12, v9

    move v9, v0

    invoke-virtual/range {v1 .. v9}, Le0/d;->b(Le0/i;Le0/i;IFLe0/i;Le0/i;II)V

    goto :goto_41

    :cond_62
    :goto_40
    move-object/from16 v20, v12

    move v12, v9

    goto :goto_41

    :cond_63
    move-object/from16 v20, v12

    const/4 v12, 0x5

    :goto_41
    if-eqz v15, :cond_65

    if-eq v13, v14, :cond_65

    iget-object v0, v11, Lg0/d;->i:Le0/i;

    iget-object v1, v15, Lg0/d;->i:Le0/i;

    invoke-virtual {v11}, Lg0/d;->d()I

    move-result v2

    neg-int v2, v2

    invoke-virtual {v10, v0, v1, v2, v12}, Le0/d;->e(Le0/i;Le0/i;II)V

    goto :goto_43

    :cond_64
    :goto_42
    move-object/from16 v20, v12

    move/from16 v22, v15

    :cond_65
    :goto_43
    if-nez v18, :cond_66

    if-eqz v19, :cond_6d

    :cond_66
    if-eqz v13, :cond_6d

    if-eq v13, v14, :cond_6d

    iget-object v0, v13, Lg0/e;->P:[Lg0/d;

    aget-object v1, v0, v16

    if-nez v14, :cond_67

    move-object v9, v13

    goto :goto_44

    :cond_67
    move-object v9, v14

    :goto_44
    add-int/lit8 v2, v16, 0x1

    iget-object v3, v9, Lg0/e;->P:[Lg0/d;

    aget-object v3, v3, v2

    iget-object v4, v1, Lg0/d;->f:Lg0/d;

    if-eqz v4, :cond_68

    iget-object v4, v4, Lg0/d;->i:Le0/i;

    goto :goto_45

    :cond_68
    move-object/from16 v4, v17

    :goto_45
    iget-object v5, v3, Lg0/d;->f:Lg0/d;

    if-eqz v5, :cond_69

    iget-object v5, v5, Lg0/d;->i:Le0/i;

    goto :goto_46

    :cond_69
    move-object/from16 v5, v17

    :goto_46
    move-object/from16 v6, v20

    if-eq v6, v9, :cond_6b

    iget-object v5, v6, Lg0/e;->P:[Lg0/d;

    aget-object v5, v5, v2

    iget-object v5, v5, Lg0/d;->f:Lg0/d;

    if-eqz v5, :cond_6a

    iget-object v5, v5, Lg0/d;->i:Le0/i;

    move-object/from16 v17, v5

    :cond_6a
    move-object/from16 v6, v17

    goto :goto_47

    :cond_6b
    move-object v6, v5

    :goto_47
    if-ne v13, v9, :cond_6c

    aget-object v3, v0, v2

    :cond_6c
    if-eqz v4, :cond_6d

    if-eqz v6, :cond_6d

    const/high16 v5, 0x3f000000    # 0.5f

    invoke-virtual {v1}, Lg0/d;->d()I

    move-result v0

    iget-object v7, v9, Lg0/e;->P:[Lg0/d;

    aget-object v2, v7, v2

    invoke-virtual {v2}, Lg0/d;->d()I

    move-result v8

    iget-object v2, v1, Lg0/d;->i:Le0/i;

    iget-object v7, v3, Lg0/d;->i:Le0/i;

    const/4 v9, 0x5

    move-object/from16 v1, p1

    move-object v3, v4

    move v4, v0

    invoke-virtual/range {v1 .. v9}, Le0/d;->b(Le0/i;Le0/i;IFLe0/i;Le0/i;II)V

    :cond_6d
    :goto_48
    add-int/lit8 v9, v22, 0x1

    const/4 v12, 0x2

    move-object/from16 v0, p0

    move-object/from16 v11, p2

    move/from16 v14, v30

    move-object/from16 v15, v31

    goto/16 :goto_1

    :cond_6e
    return-void
.end method

.method public static c0(FII)I
    .locals 1

    invoke-static {p2}, Landroid/graphics/Color;->alpha(I)I

    move-result v0

    int-to-float v0, v0

    mul-float/2addr v0, p0

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result p0

    invoke-static {p2, p0}, Lr0/a;->j(II)I

    move-result p0

    invoke-static {p0, p1}, Lr0/a;->h(II)I

    move-result p0

    return p0
.end method

.method public static d(Landroid/view/View;)V
    .locals 9

    if-nez p0, :cond_0

    return-void

    :cond_0
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lh7/c;->a(Landroid/content/Context;)Lh7/c;

    move-result-object v1

    sget-object v2, Lh7/a;->T:Lh7/a;

    invoke-virtual {v1, v2}, Lh7/c;->m(Lh7/a;)Z

    move-result v1

    invoke-static {v0}, Lh7/c;->a(Landroid/content/Context;)Lh7/c;

    move-result-object v3

    sget-object v4, Lh7/a;->U:Lh7/a;

    invoke-virtual {v3, v4}, Lh7/c;->m(Lh7/a;)Z

    move-result v3

    invoke-static {p0}, Lk9/a;->t0(Landroid/view/View;)Z

    move-result v5

    if-eqz v5, :cond_8

    if-nez v1, :cond_1

    if-eqz v3, :cond_8

    :cond_1
    const/4 v5, 0x2

    new-array v5, v5, [I

    fill-array-data v5, :array_0

    invoke-virtual {v0, v5}, Landroid/content/Context;->obtainStyledAttributes([I)Landroid/content/res/TypedArray;

    move-result-object v5

    const/4 v6, 0x0

    invoke-virtual {v5, v6, v6}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result v7

    const/4 v8, 0x1

    invoke-virtual {v5, v8, v6}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result v6

    invoke-virtual {v5}, Landroid/content/res/TypedArray;->recycle()V

    const/4 v5, 0x0

    if-eqz v1, :cond_2

    invoke-static {v0}, Lh7/c;->a(Landroid/content/Context;)Lh7/c;

    move-result-object v1

    invoke-virtual {v1, v0, v2, v5}, Lh7/c;->e(Landroid/content/Context;Lh7/a;F)F

    move-result v1

    float-to-int v1, v1

    sub-int/2addr v1, v7

    goto :goto_0

    :cond_2
    invoke-virtual {p0}, Landroid/view/View;->getPaddingStart()I

    move-result v1

    :goto_0
    const v7, 0x7f0a058c

    if-eqz v3, :cond_3

    invoke-static {v0}, Lh7/c;->a(Landroid/content/Context;)Lh7/c;

    move-result-object v3

    invoke-virtual {v3, v0, v4, v5}, Lh7/c;->e(Landroid/content/Context;Lh7/a;F)F

    move-result v3

    float-to-int v3, v3

    sub-int/2addr v3, v6

    invoke-virtual {p0}, Landroid/view/View;->getId()I

    move-result v4

    if-ne v4, v7, :cond_4

    invoke-static {v0}, Lh7/c;->a(Landroid/content/Context;)Lh7/c;

    move-result-object v3

    invoke-virtual {v3, v0, v2, v5}, Lh7/c;->e(Landroid/content/Context;Lh7/a;F)F

    move-result v0

    float-to-int v0, v0

    sub-int v3, v0, v6

    goto :goto_1

    :cond_3
    invoke-virtual {p0}, Landroid/view/View;->getPaddingEnd()I

    move-result v3

    invoke-virtual {p0}, Landroid/view/View;->getId()I

    move-result v0

    if-ne v0, v7, :cond_4

    invoke-virtual {p0}, Landroid/view/View;->getPaddingStart()I

    move-result v3

    :cond_4
    :goto_1
    invoke-virtual {p0}, Landroid/view/View;->getPaddingStart()I

    move-result v0

    if-ne v1, v0, :cond_5

    invoke-virtual {p0}, Landroid/view/View;->getPaddingEnd()I

    move-result v0

    if-eq v3, v0, :cond_8

    :cond_5
    invoke-virtual {p0}, Landroid/view/View;->getId()I

    move-result v0

    if-ne v0, v7, :cond_7

    invoke-virtual {p0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    instance-of v2, v0, Landroid/view/ViewGroup$MarginLayoutParams;

    if-eqz v2, :cond_6

    check-cast v0, Landroid/view/ViewGroup$MarginLayoutParams;

    goto :goto_2

    :cond_6
    new-instance v2, Landroid/view/ViewGroup$MarginLayoutParams;

    invoke-direct {v2, v0}, Landroid/view/ViewGroup$MarginLayoutParams;-><init>(Landroid/view/ViewGroup$LayoutParams;)V

    move-object v0, v2

    :goto_2
    invoke-virtual {p0}, Landroid/view/View;->getPaddingTop()I

    move-result v2

    invoke-virtual {p0}, Landroid/view/View;->getPaddingBottom()I

    move-result p0

    invoke-virtual {v0, v1, v2, v3, p0}, Landroid/view/ViewGroup$MarginLayoutParams;->setMargins(IIII)V

    goto :goto_3

    :cond_7
    invoke-virtual {p0}, Landroid/view/View;->getPaddingTop()I

    move-result v0

    invoke-virtual {p0}, Landroid/view/View;->getPaddingBottom()I

    move-result v2

    invoke-virtual {p0, v1, v0, v3, v2}, Landroid/view/View;->setPadding(IIII)V

    :cond_8
    :goto_3
    return-void

    :array_0
    .array-data 4
        0x7f04056a
        0x7f040569
    .end array-data
.end method

.method public static varargs d0(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;
    .locals 9

    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    const/4 v0, 0x0

    if-nez p1, :cond_0

    const/4 p1, 0x1

    new-array p1, p1, [Ljava/lang/Object;

    const-string v1, "(Object[])null"

    aput-object v1, p1, v0

    goto :goto_2

    :cond_0
    move v1, v0

    :goto_0
    array-length v2, p1

    if-ge v1, v2, :cond_1

    aget-object v2, p1, v1

    :try_start_0
    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v5, 0x40

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-static {v2}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v4, "com.google.common.base.Strings"

    invoke-static {v4}, Ljava/util/logging/Logger;->getLogger(Ljava/lang/String;)Ljava/util/logging/Logger;

    move-result-object v4

    sget-object v5, Ljava/util/logging/Level;->WARNING:Ljava/util/logging/Level;

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "Exception during lenientFormat for "

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4, v5, v6, v3}, Ljava/util/logging/Logger;->log(Ljava/util/logging/Level;Ljava/lang/String;Ljava/lang/Throwable;)V

    const-string v4, "<"

    const-string v5, " threw "

    invoke-static {v4, v2, v5}, Landroid/support/v4/media/e;->t(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ">"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    :goto_1
    aput-object v2, p1, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    :goto_2
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    array-length v3, p1

    mul-int/lit8 v3, v3, 0x10

    add-int/2addr v3, v2

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(I)V

    move v2, v0

    :goto_3
    array-length v3, p1

    if-ge v0, v3, :cond_3

    const-string v3, "%s"

    invoke-virtual {p0, v3, v2}, Ljava/lang/String;->indexOf(Ljava/lang/String;I)I

    move-result v3

    const/4 v4, -0x1

    if-ne v3, v4, :cond_2

    goto :goto_4

    :cond_2
    invoke-virtual {v1, p0, v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;II)Ljava/lang/StringBuilder;

    add-int/lit8 v2, v0, 0x1

    aget-object v0, p1, v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    add-int/lit8 v0, v3, 0x2

    move v8, v2

    move v2, v0

    move v0, v8

    goto :goto_3

    :cond_3
    :goto_4
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v3

    invoke-virtual {v1, p0, v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;II)Ljava/lang/StringBuilder;

    array-length p0, p1

    if-ge v0, p0, :cond_5

    const-string p0, " ["

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 p0, v0, 0x1

    aget-object v0, p1, v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    :goto_5
    array-length v0, p1

    if-ge p0, v0, :cond_4

    const-string v0, ", "

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v0, p0, 0x1

    aget-object p0, p1, p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move p0, v0

    goto :goto_5

    :cond_4
    const/16 p0, 0x5d

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :cond_5
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static e(Landroid/os/Bundle;Landroid/os/Bundle;)Z
    .locals 6

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    const/4 v1, 0x0

    const-string v2, "android.media.browse.extra.PAGE_SIZE"

    const-string v3, "android.media.browse.extra.PAGE"

    const/4 v4, -0x1

    if-nez p0, :cond_2

    invoke-virtual {p1, v3, v4}, Landroid/os/BaseBundle;->getInt(Ljava/lang/String;I)I

    move-result p0

    if-ne p0, v4, :cond_1

    invoke-virtual {p1, v2, v4}, Landroid/os/BaseBundle;->getInt(Ljava/lang/String;I)I

    move-result p0

    if-ne p0, v4, :cond_1

    goto :goto_0

    :cond_1
    move v0, v1

    :goto_0
    return v0

    :cond_2
    if-nez p1, :cond_4

    invoke-virtual {p0, v3, v4}, Landroid/os/BaseBundle;->getInt(Ljava/lang/String;I)I

    move-result p1

    if-ne p1, v4, :cond_3

    invoke-virtual {p0, v2, v4}, Landroid/os/BaseBundle;->getInt(Ljava/lang/String;I)I

    move-result p0

    if-ne p0, v4, :cond_3

    goto :goto_1

    :cond_3
    move v0, v1

    :goto_1
    return v0

    :cond_4
    invoke-virtual {p0, v3, v4}, Landroid/os/BaseBundle;->getInt(Ljava/lang/String;I)I

    move-result v5

    invoke-virtual {p1, v3, v4}, Landroid/os/BaseBundle;->getInt(Ljava/lang/String;I)I

    move-result v3

    if-ne v5, v3, :cond_5

    invoke-virtual {p0, v2, v4}, Landroid/os/BaseBundle;->getInt(Ljava/lang/String;I)I

    move-result p0

    invoke-virtual {p1, v2, v4}, Landroid/os/BaseBundle;->getInt(Ljava/lang/String;I)I

    move-result p1

    if-ne p0, p1, :cond_5

    goto :goto_2

    :cond_5
    move v0, v1

    :goto_2
    return v0
.end method

.method public static e0(Landroid/widget/ImageView;Ll2/b;Lcom/facebook/shimmer/ShimmerFrameLayout;)Lv1/h;
    .locals 10

    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getDefault()Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v2

    const-string v0, "<this>"

    invoke-static {p0, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "dispatcher"

    invoke-static {v2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "iconFlow"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "shimmerLayout"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v0, 0x0

    invoke-virtual {p2, v0}, Landroid/view/View;->setVisibility(I)V

    iget-object v1, p2, Lcom/facebook/shimmer/ShimmerFrameLayout;->h:Li5/d;

    iget-object v3, v1, Li5/d;->e:Landroid/animation/ValueAnimator;

    if-eqz v3, :cond_1

    if-eqz v3, :cond_0

    invoke-virtual {v3}, Landroid/animation/ValueAnimator;->isStarted()Z

    move-result v3

    if-eqz v3, :cond_0

    const/4 v0, 0x1

    :cond_0
    if-nez v0, :cond_1

    invoke-virtual {v1}, Landroid/graphics/drawable/Drawable;->getCallback()Landroid/graphics/drawable/Drawable$Callback;

    move-result-object v0

    if-eqz v0, :cond_1

    iget-object v0, v1, Li5/d;->e:Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->start()V

    :cond_1
    invoke-static {v2}, Lkotlinx/coroutines/CoroutineScopeKt;->CoroutineScope(Lkotlin/coroutines/CoroutineContext;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v6

    const/4 v7, 0x0

    const/4 v8, 0x0

    new-instance v9, Lk2/e;

    const/4 v5, 0x0

    move-object v0, v9

    move-object v1, p1

    move-object v3, p0

    move-object v4, p2

    invoke-direct/range {v0 .. v5}, Lk2/e;-><init>(Ll2/b;Lkotlinx/coroutines/CoroutineDispatcher;Landroid/widget/ImageView;Lcom/facebook/shimmer/ShimmerFrameLayout;Lkotlin/coroutines/Continuation;)V

    const/4 p0, 0x3

    const/4 p1, 0x0

    move-object v3, v6

    move-object v4, v7

    move-object v5, v8

    move-object v6, v9

    move v7, p0

    move-object v8, p1

    invoke-static/range {v3 .. v8}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    move-result-object p0

    new-instance p1, Lv1/h;

    const/4 v0, 0x2

    invoke-direct {p1, v0, p2, p0}, Lv1/h;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    return-object p1
.end method

.method public static f(Ljava/lang/String;IILjava/lang/String;)V
    .locals 4

    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p3, v1, v2

    const-string v3, "%s cannot be null."

    invoke-static {v3, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    if-eqz p0, :cond_1

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p0

    if-gt p0, p2, :cond_0

    if-lt p0, p1, :cond_0

    move p0, v0

    goto :goto_0

    :cond_0
    move p0, v2

    :goto_0
    const/4 v1, 0x3

    new-array v1, v1, [Ljava/lang/Object;

    aput-object p3, v1, v2

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    aput-object p1, v1, v0

    const/4 p1, 0x2

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    aput-object p2, v1, p1

    const-string p1, "Length of %s should be in the range [%s-%s]"

    invoke-static {p1, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1, p0}, Lxn/s;->e(Ljava/lang/String;Z)V

    return-void

    :cond_1
    new-instance p0, Ljava/lang/NullPointerException;

    invoke-direct {p0, v1}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static f0(Landroid/content/Context;Lg7/a;)V
    .locals 6

    if-eqz p0, :cond_0

    invoke-static {p0}, Lf7/f;->a(Landroid/content/Context;)Lf7/f;

    move-result-object p0

    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    new-instance v1, Landroid/os/Bundle;

    invoke-direct {v1}, Landroid/os/Bundle;-><init>()V

    const-string v2, "CustomEvent_version"

    const/4 v3, 0x1

    invoke-virtual {v1, v2, v3}, Landroid/os/BaseBundle;->putInt(Ljava/lang/String;I)V

    const-string v2, "CustomEvent_timestamp"

    iget-wide v4, p1, Lg7/a;->e:J

    invoke-virtual {v1, v2, v4, v5}, Landroid/os/BaseBundle;->putLong(Ljava/lang/String;J)V

    iget-object v2, p1, Lg7/a;->h:Lg7/b;

    invoke-static {v2}, Lg7/b;->a(Lg7/b;)Landroid/os/Bundle;

    move-result-object v2

    const-string v4, "CustomEvent_metricKey"

    invoke-virtual {v1, v4, v2}, Landroid/os/Bundle;->putBundle(Ljava/lang/String;Landroid/os/Bundle;)V

    new-instance v2, Landroid/os/PersistableBundle;

    iget-object v4, p1, Lg7/a;->i:Landroid/os/PersistableBundle;

    invoke-direct {v2, v4}, Landroid/os/PersistableBundle;-><init>(Landroid/os/PersistableBundle;)V

    sget-object v4, Lf7/d;->a:Lj7/a;

    new-instance v4, Landroid/os/Bundle;

    invoke-direct {v4}, Landroid/os/Bundle;-><init>()V

    invoke-virtual {v4, v2}, Landroid/os/BaseBundle;->putAll(Landroid/os/PersistableBundle;)V

    const-string v2, "CustomEvent_bundleValues"

    invoke-virtual {v1, v2, v4}, Landroid/os/Bundle;->putBundle(Ljava/lang/String;Landroid/os/Bundle;)V

    new-instance v2, Landroid/os/Bundle;

    invoke-direct {v2}, Landroid/os/Bundle;-><init>()V

    iget-object p1, p1, Lg7/a;->j:Landroid/os/PersistableBundle;

    invoke-virtual {v2, p1}, Landroid/os/BaseBundle;->putAll(Landroid/os/PersistableBundle;)V

    const-string p1, "CustomEvent_pii_bundleValues"

    invoke-virtual {v1, p1, v2}, Landroid/os/Bundle;->putBundle(Ljava/lang/String;Landroid/os/Bundle;)V

    const-string p1, "CustomEvent_bundle"

    invoke-virtual {v0, p1, v1}, Landroid/os/Bundle;->putParcelable(Ljava/lang/String;Landroid/os/Parcelable;)V

    invoke-virtual {p0, v3, v0}, Lf7/f;->b(ILandroid/os/Bundle;)V

    return-void

    :cond_0
    new-instance p0, Ljava/lang/NullPointerException;

    const-string p1, "Context cannot be null."

    invoke-direct {p0, p1}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static g(Lzn/a;)Landroidx/recyclerview/widget/t;
    .locals 21

    move-object/from16 v0, p0

    invoke-virtual/range {p0 .. p0}, Lzn/a;->x()I

    move-result v1

    invoke-virtual/range {p0 .. p0}, Lzn/a;->w()I

    move-result v2

    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    new-instance v5, Landroidx/recyclerview/widget/v;

    invoke-direct {v5, v1, v2}, Landroidx/recyclerview/widget/v;-><init>(II)V

    invoke-virtual {v4, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/2addr v1, v2

    const/4 v2, 0x1

    add-int/2addr v1, v2

    div-int/lit8 v1, v1, 0x2

    mul-int/lit8 v1, v1, 0x2

    add-int/2addr v1, v2

    new-array v5, v1, [I

    div-int/lit8 v6, v1, 0x2

    new-array v1, v1, [I

    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    :goto_0
    invoke-virtual {v4}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v8

    if-nez v8, :cond_1e

    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v8

    sub-int/2addr v8, v2

    invoke-virtual {v4, v8}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Landroidx/recyclerview/widget/v;

    iget v9, v8, Landroidx/recyclerview/widget/v;->b:I

    iget v10, v8, Landroidx/recyclerview/widget/v;->a:I

    sub-int v11, v9, v10

    if-lt v11, v2, :cond_15

    iget v14, v8, Landroidx/recyclerview/widget/v;->d:I

    iget v15, v8, Landroidx/recyclerview/widget/v;->c:I

    sub-int/2addr v14, v15

    if-ge v14, v2, :cond_0

    goto/16 :goto_11

    :cond_0
    add-int/2addr v14, v11

    add-int/2addr v14, v2

    div-int/lit8 v14, v14, 0x2

    add-int v11, v2, v6

    aput v10, v5, v11

    aput v9, v1, v11

    const/4 v9, 0x0

    :goto_1
    if-ge v9, v14, :cond_15

    iget v10, v8, Landroidx/recyclerview/widget/v;->b:I

    iget v11, v8, Landroidx/recyclerview/widget/v;->a:I

    sub-int/2addr v10, v11

    iget v11, v8, Landroidx/recyclerview/widget/v;->d:I

    iget v15, v8, Landroidx/recyclerview/widget/v;->c:I

    sub-int/2addr v11, v15

    sub-int/2addr v10, v11

    invoke-static {v10}, Ljava/lang/Math;->abs(I)I

    move-result v10

    rem-int/lit8 v10, v10, 0x2

    if-ne v10, v2, :cond_1

    move v10, v2

    goto :goto_2

    :cond_1
    const/4 v10, 0x0

    :goto_2
    iget v11, v8, Landroidx/recyclerview/widget/v;->b:I

    iget v15, v8, Landroidx/recyclerview/widget/v;->a:I

    sub-int/2addr v11, v15

    iget v15, v8, Landroidx/recyclerview/widget/v;->d:I

    iget v12, v8, Landroidx/recyclerview/widget/v;->c:I

    sub-int/2addr v15, v12

    sub-int/2addr v11, v15

    neg-int v12, v9

    move v15, v12

    :goto_3
    if-gt v15, v9, :cond_9

    if-eq v15, v12, :cond_3

    if-eq v15, v9, :cond_2

    add-int/lit8 v16, v15, 0x1

    add-int v16, v16, v6

    aget v2, v5, v16

    add-int/lit8 v16, v15, -0x1

    add-int v16, v16, v6

    aget v13, v5, v16

    if-le v2, v13, :cond_2

    goto :goto_4

    :cond_2
    add-int/lit8 v2, v15, -0x1

    add-int/2addr v2, v6

    aget v2, v5, v2

    add-int/lit8 v13, v2, 0x1

    goto :goto_5

    :cond_3
    :goto_4
    add-int/lit8 v2, v15, 0x1

    add-int/2addr v2, v6

    aget v2, v5, v2

    move v13, v2

    :goto_5
    move/from16 v16, v14

    iget v14, v8, Landroidx/recyclerview/widget/v;->c:I

    move-object/from16 v17, v4

    iget v4, v8, Landroidx/recyclerview/widget/v;->a:I

    sub-int v4, v13, v4

    add-int/2addr v4, v14

    sub-int/2addr v4, v15

    if-eqz v9, :cond_5

    if-eq v13, v2, :cond_4

    goto :goto_6

    :cond_4
    add-int/lit8 v14, v4, -0x1

    goto :goto_7

    :cond_5
    :goto_6
    move v14, v4

    :goto_7
    move-object/from16 v18, v7

    :goto_8
    iget v7, v8, Landroidx/recyclerview/widget/v;->b:I

    if-ge v13, v7, :cond_6

    iget v7, v8, Landroidx/recyclerview/widget/v;->d:I

    if-ge v4, v7, :cond_6

    invoke-virtual {v0, v13, v4}, Lzn/a;->d(II)Z

    move-result v7

    if-eqz v7, :cond_6

    add-int/lit8 v13, v13, 0x1

    add-int/lit8 v4, v4, 0x1

    goto :goto_8

    :cond_6
    add-int v7, v15, v6

    aput v13, v5, v7

    if-eqz v10, :cond_7

    sub-int v7, v11, v15

    move/from16 v19, v10

    add-int/lit8 v10, v12, 0x1

    if-lt v7, v10, :cond_8

    add-int/lit8 v10, v9, -0x1

    if-gt v7, v10, :cond_8

    add-int/2addr v7, v6

    aget v7, v1, v7

    if-gt v7, v13, :cond_8

    new-instance v7, Landroidx/recyclerview/widget/w;

    invoke-direct {v7}, Landroidx/recyclerview/widget/w;-><init>()V

    iput v2, v7, Landroidx/recyclerview/widget/w;->a:I

    iput v14, v7, Landroidx/recyclerview/widget/w;->b:I

    iput v13, v7, Landroidx/recyclerview/widget/w;->c:I

    iput v4, v7, Landroidx/recyclerview/widget/w;->d:I

    const/4 v2, 0x0

    iput-boolean v2, v7, Landroidx/recyclerview/widget/w;->e:Z

    goto :goto_9

    :cond_7
    move/from16 v19, v10

    :cond_8
    const/4 v2, 0x0

    add-int/lit8 v15, v15, 0x2

    move/from16 v14, v16

    move-object/from16 v4, v17

    move-object/from16 v7, v18

    move/from16 v10, v19

    const/4 v2, 0x1

    goto/16 :goto_3

    :cond_9
    move-object/from16 v17, v4

    move-object/from16 v18, v7

    move/from16 v16, v14

    const/4 v2, 0x0

    const/4 v7, 0x0

    :goto_9
    if-eqz v7, :cond_a

    move-object v12, v7

    move-object/from16 v19, v8

    goto/16 :goto_12

    :cond_a
    iget v4, v8, Landroidx/recyclerview/widget/v;->b:I

    iget v7, v8, Landroidx/recyclerview/widget/v;->a:I

    sub-int/2addr v4, v7

    iget v7, v8, Landroidx/recyclerview/widget/v;->d:I

    iget v10, v8, Landroidx/recyclerview/widget/v;->c:I

    sub-int/2addr v7, v10

    sub-int/2addr v4, v7

    rem-int/lit8 v7, v4, 0x2

    if-nez v7, :cond_b

    const/4 v7, 0x1

    goto :goto_a

    :cond_b
    move v7, v2

    :goto_a
    move v10, v12

    :goto_b
    if-gt v10, v9, :cond_13

    if-eq v10, v12, :cond_d

    if-eq v10, v9, :cond_c

    add-int/lit8 v11, v10, 0x1

    add-int/2addr v11, v6

    aget v11, v1, v11

    add-int/lit8 v13, v10, -0x1

    add-int/2addr v13, v6

    aget v13, v1, v13

    if-ge v11, v13, :cond_c

    goto :goto_c

    :cond_c
    add-int/lit8 v11, v10, -0x1

    add-int/2addr v11, v6

    aget v11, v1, v11

    add-int/lit8 v13, v11, -0x1

    goto :goto_d

    :cond_d
    :goto_c
    add-int/lit8 v11, v10, 0x1

    add-int/2addr v11, v6

    aget v11, v1, v11

    move v13, v11

    :goto_d
    iget v14, v8, Landroidx/recyclerview/widget/v;->d:I

    iget v15, v8, Landroidx/recyclerview/widget/v;->b:I

    sub-int/2addr v15, v13

    sub-int/2addr v15, v10

    sub-int/2addr v14, v15

    if-eqz v9, :cond_f

    if-eq v13, v11, :cond_e

    goto :goto_e

    :cond_e
    add-int/lit8 v15, v14, 0x1

    goto :goto_f

    :cond_f
    :goto_e
    move v15, v14

    :goto_f
    iget v2, v8, Landroidx/recyclerview/widget/v;->a:I

    if-le v13, v2, :cond_10

    iget v2, v8, Landroidx/recyclerview/widget/v;->c:I

    if-le v14, v2, :cond_10

    add-int/lit8 v2, v13, -0x1

    move-object/from16 v19, v8

    add-int/lit8 v8, v14, -0x1

    invoke-virtual {v0, v2, v8}, Lzn/a;->d(II)Z

    move-result v20

    if-eqz v20, :cond_11

    move v13, v2

    move v14, v8

    move-object/from16 v8, v19

    goto :goto_f

    :cond_10
    move-object/from16 v19, v8

    :cond_11
    add-int v2, v10, v6

    aput v13, v1, v2

    if-eqz v7, :cond_12

    sub-int v2, v4, v10

    if-lt v2, v12, :cond_12

    if-gt v2, v9, :cond_12

    add-int/2addr v2, v6

    aget v2, v5, v2

    if-lt v2, v13, :cond_12

    new-instance v2, Landroidx/recyclerview/widget/w;

    invoke-direct {v2}, Landroidx/recyclerview/widget/w;-><init>()V

    iput v13, v2, Landroidx/recyclerview/widget/w;->a:I

    iput v14, v2, Landroidx/recyclerview/widget/w;->b:I

    iput v11, v2, Landroidx/recyclerview/widget/w;->c:I

    iput v15, v2, Landroidx/recyclerview/widget/w;->d:I

    const/4 v4, 0x1

    iput-boolean v4, v2, Landroidx/recyclerview/widget/w;->e:Z

    goto :goto_10

    :cond_12
    add-int/lit8 v10, v10, 0x2

    move-object/from16 v8, v19

    const/4 v2, 0x0

    goto :goto_b

    :cond_13
    move-object/from16 v19, v8

    const/4 v2, 0x0

    :goto_10
    if-eqz v2, :cond_14

    move-object v12, v2

    goto :goto_12

    :cond_14
    add-int/lit8 v9, v9, 0x1

    move/from16 v14, v16

    move-object/from16 v4, v17

    move-object/from16 v7, v18

    move-object/from16 v8, v19

    const/4 v2, 0x1

    goto/16 :goto_1

    :cond_15
    :goto_11
    move-object/from16 v17, v4

    move-object/from16 v18, v7

    move-object/from16 v19, v8

    const/4 v12, 0x0

    :goto_12
    if-eqz v12, :cond_1d

    invoke-virtual {v12}, Landroidx/recyclerview/widget/w;->a()I

    move-result v2

    if-lez v2, :cond_1b

    iget v2, v12, Landroidx/recyclerview/widget/w;->d:I

    iget v4, v12, Landroidx/recyclerview/widget/w;->b:I

    sub-int/2addr v2, v4

    iget v7, v12, Landroidx/recyclerview/widget/w;->c:I

    iget v8, v12, Landroidx/recyclerview/widget/w;->a:I

    sub-int/2addr v7, v8

    if-eq v2, v7, :cond_16

    const/4 v9, 0x1

    goto :goto_13

    :cond_16
    const/4 v9, 0x0

    :goto_13
    if-eqz v9, :cond_1a

    iget-boolean v9, v12, Landroidx/recyclerview/widget/w;->e:Z

    if-eqz v9, :cond_17

    new-instance v2, Landroidx/recyclerview/widget/s;

    invoke-virtual {v12}, Landroidx/recyclerview/widget/w;->a()I

    move-result v7

    invoke-direct {v2, v8, v4, v7}, Landroidx/recyclerview/widget/s;-><init>(III)V

    goto :goto_15

    :cond_17
    if-le v2, v7, :cond_18

    const/4 v13, 0x1

    goto :goto_14

    :cond_18
    const/4 v13, 0x0

    :goto_14
    if-eqz v13, :cond_19

    new-instance v2, Landroidx/recyclerview/widget/s;

    add-int/lit8 v4, v4, 0x1

    invoke-virtual {v12}, Landroidx/recyclerview/widget/w;->a()I

    move-result v7

    invoke-direct {v2, v8, v4, v7}, Landroidx/recyclerview/widget/s;-><init>(III)V

    goto :goto_15

    :cond_19
    new-instance v2, Landroidx/recyclerview/widget/s;

    add-int/lit8 v8, v8, 0x1

    invoke-virtual {v12}, Landroidx/recyclerview/widget/w;->a()I

    move-result v7

    invoke-direct {v2, v8, v4, v7}, Landroidx/recyclerview/widget/s;-><init>(III)V

    goto :goto_15

    :cond_1a
    new-instance v2, Landroidx/recyclerview/widget/s;

    invoke-direct {v2, v8, v4, v7}, Landroidx/recyclerview/widget/s;-><init>(III)V

    :goto_15
    invoke-virtual {v3, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_1b
    invoke-virtual/range {v18 .. v18}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_1c

    new-instance v2, Landroidx/recyclerview/widget/v;

    invoke-direct {v2}, Landroidx/recyclerview/widget/v;-><init>()V

    move-object/from16 v7, v18

    move-object/from16 v8, v19

    const/4 v4, 0x1

    goto :goto_16

    :cond_1c
    invoke-virtual/range {v18 .. v18}, Ljava/util/ArrayList;->size()I

    move-result v2

    const/4 v4, 0x1

    sub-int/2addr v2, v4

    move-object/from16 v7, v18

    invoke-virtual {v7, v2}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroidx/recyclerview/widget/v;

    move-object/from16 v8, v19

    :goto_16
    iget v9, v8, Landroidx/recyclerview/widget/v;->a:I

    iput v9, v2, Landroidx/recyclerview/widget/v;->a:I

    iget v9, v8, Landroidx/recyclerview/widget/v;->c:I

    iput v9, v2, Landroidx/recyclerview/widget/v;->c:I

    iget v9, v12, Landroidx/recyclerview/widget/w;->a:I

    iput v9, v2, Landroidx/recyclerview/widget/v;->b:I

    iget v9, v12, Landroidx/recyclerview/widget/w;->b:I

    iput v9, v2, Landroidx/recyclerview/widget/v;->d:I

    move-object/from16 v9, v17

    invoke-virtual {v9, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget v2, v8, Landroidx/recyclerview/widget/v;->b:I

    iput v2, v8, Landroidx/recyclerview/widget/v;->b:I

    iget v2, v8, Landroidx/recyclerview/widget/v;->d:I

    iput v2, v8, Landroidx/recyclerview/widget/v;->d:I

    iget v2, v12, Landroidx/recyclerview/widget/w;->c:I

    iput v2, v8, Landroidx/recyclerview/widget/v;->a:I

    iget v2, v12, Landroidx/recyclerview/widget/w;->d:I

    iput v2, v8, Landroidx/recyclerview/widget/v;->c:I

    invoke-virtual {v9, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_17

    :cond_1d
    move-object/from16 v9, v17

    move-object/from16 v7, v18

    move-object/from16 v8, v19

    const/4 v4, 0x1

    invoke-virtual {v7, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :goto_17
    move v2, v4

    move-object v4, v9

    goto/16 :goto_0

    :cond_1e
    sget-object v2, Lk9/a;->j:Lk0/i;

    invoke-static {v3, v2}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    new-instance v2, Landroidx/recyclerview/widget/t;

    invoke-direct {v2, v0, v3, v5, v1}, Landroidx/recyclerview/widget/t;-><init>(Lzn/a;Ljava/util/ArrayList;[I[I)V

    return-object v2
.end method

.method public static g0(Ll4/c;La4/j;)Lg4/a;
    .locals 4

    new-instance v0, Lg4/a;

    sget-object v1, Lqh/a;->j:Lqh/a;

    const/high16 v2, 0x3f800000    # 1.0f

    const/4 v3, 0x0

    invoke-static {p0, p1, v2, v1, v3}, Lk4/q;->a(Ll4/b;La4/j;FLk4/h0;Z)Ljava/util/ArrayList;

    move-result-object p0

    invoke-direct {v0, p0, v3}, Lg4/a;-><init>(Ljava/util/List;I)V

    return-object v0
.end method

.method public static h(Z)V
    .locals 0

    if-eqz p0, :cond_0

    return-void

    :cond_0
    new-instance p0, Ljava/lang/IllegalArgumentException;

    invoke-direct {p0}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw p0
.end method

.method public static h0(Ll4/b;La4/j;Z)Lg4/b;
    .locals 3

    new-instance v0, Lg4/b;

    if-eqz p2, :cond_0

    invoke-static {}, Lm4/g;->c()F

    move-result p2

    goto :goto_0

    :cond_0
    const/high16 p2, 0x3f800000    # 1.0f

    :goto_0
    sget-object v1, Lk4/i;->e:Lk4/i;

    const/4 v2, 0x0

    invoke-static {p0, p1, p2, v1, v2}, Lk4/q;->a(Ll4/b;La4/j;FLk4/h0;Z)Ljava/util/ArrayList;

    move-result-object p0

    invoke-direct {v0, p0}, Lg4/b;-><init>(Ljava/util/ArrayList;)V

    return-object v0
.end method

.method public static i(ZLjava/lang/String;)V
    .locals 0

    if-eqz p0, :cond_0

    return-void

    :cond_0
    new-instance p0, Ljava/lang/IllegalArgumentException;

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static i0(Ll4/c;La4/j;)Lg4/a;
    .locals 4

    new-instance v0, Lg4/a;

    sget-object v1, Lk4/n;->e:Lk4/n;

    const/high16 v2, 0x3f800000    # 1.0f

    const/4 v3, 0x0

    invoke-static {p0, p1, v2, v1, v3}, Lk4/q;->a(Ll4/b;La4/j;FLk4/h0;Z)Ljava/util/ArrayList;

    move-result-object p0

    const/4 p1, 0x2

    invoke-direct {v0, p0, p1}, Lg4/a;-><init>(Ljava/util/List;I)V

    return-object v0
.end method

.method public static j(I)V
    .locals 0

    if-ltz p0, :cond_0

    return-void

    :cond_0
    new-instance p0, Ljava/lang/IllegalArgumentException;

    invoke-direct {p0}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw p0
.end method

.method public static j0(Ll4/c;La4/j;)Lg4/a;
    .locals 4

    new-instance v0, Lg4/a;

    invoke-static {}, Lm4/g;->c()F

    move-result v1

    sget-object v2, Lk4/v;->e:Lk4/v;

    const/4 v3, 0x1

    invoke-static {p0, p1, v1, v2, v3}, Lk4/q;->a(Ll4/b;La4/j;FLk4/h0;Z)Ljava/util/ArrayList;

    move-result-object p0

    const/4 p1, 0x3

    invoke-direct {v0, p0, p1}, Lg4/a;-><init>(Ljava/util/List;I)V

    return-object v0
.end method

.method public static k(Ljava/lang/String;)V
    .locals 2

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v1

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    if-nez v0, :cond_1

    return-void

    :cond_1
    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-direct {v0, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static k0(ILandroid/graphics/PorterDuff$Mode;)Landroid/graphics/PorterDuff$Mode;
    .locals 1

    const/4 v0, 0x3

    if-eq p0, v0, :cond_2

    const/4 v0, 0x5

    if-eq p0, v0, :cond_1

    const/16 v0, 0x9

    if-eq p0, v0, :cond_0

    packed-switch p0, :pswitch_data_0

    return-object p1

    :pswitch_0
    sget-object p0, Landroid/graphics/PorterDuff$Mode;->ADD:Landroid/graphics/PorterDuff$Mode;

    return-object p0

    :pswitch_1
    sget-object p0, Landroid/graphics/PorterDuff$Mode;->SCREEN:Landroid/graphics/PorterDuff$Mode;

    return-object p0

    :pswitch_2
    sget-object p0, Landroid/graphics/PorterDuff$Mode;->MULTIPLY:Landroid/graphics/PorterDuff$Mode;

    return-object p0

    :cond_0
    sget-object p0, Landroid/graphics/PorterDuff$Mode;->SRC_ATOP:Landroid/graphics/PorterDuff$Mode;

    return-object p0

    :cond_1
    sget-object p0, Landroid/graphics/PorterDuff$Mode;->SRC_IN:Landroid/graphics/PorterDuff$Mode;

    return-object p0

    :cond_2
    sget-object p0, Landroid/graphics/PorterDuff$Mode;->SRC_OVER:Landroid/graphics/PorterDuff$Mode;

    return-object p0

    :pswitch_data_0
    .packed-switch 0xe
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public static l(Ljava/lang/Object;Ljava/lang/String;)V
    .locals 0

    if-eqz p0, :cond_0

    return-void

    :cond_0
    new-instance p0, Ljava/lang/NullPointerException;

    invoke-direct {p0, p1}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static l0(Landroid/animation/AnimatorSet;Ljava/util/ArrayList;)V
    .locals 10

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v0

    const-wide/16 v1, 0x0

    const/4 v3, 0x0

    move v4, v3

    :goto_0
    if-ge v4, v0, :cond_0

    invoke-virtual {p1, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/animation/Animator;

    invoke-virtual {v5}, Landroid/animation/Animator;->getStartDelay()J

    move-result-wide v6

    invoke-virtual {v5}, Landroid/animation/Animator;->getDuration()J

    move-result-wide v8

    add-long/2addr v8, v6

    invoke-static {v1, v2, v8, v9}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v1

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x2

    new-array v0, v0, [I

    fill-array-data v0, :array_0

    invoke-static {v0}, Landroid/animation/ValueAnimator;->ofInt([I)Landroid/animation/ValueAnimator;

    move-result-object v0

    invoke-virtual {v0, v1, v2}, Landroid/animation/Animator;->setDuration(J)Landroid/animation/Animator;

    invoke-virtual {p1, v3, v0}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    invoke-virtual {p0, p1}, Landroid/animation/AnimatorSet;->playTogether(Ljava/util/Collection;)V

    return-void

    :array_0
    .array-data 4
        0x0
        0x0
    .end array-data
.end method

.method public static m(I)V
    .locals 1

    sget-object v0, Lk9/a;->m:Lzj/a;

    if-nez v0, :cond_0

    const-string p0, "collapseTray"

    invoke-static {p0}, Lk9/a;->u0(Ljava/lang/String;)V

    return-void

    :cond_0
    invoke-interface {v0, p0}, Lzj/a;->collapseTray(I)V

    return-void
.end method

.method public static final m0(Landroid/view/View;Landroidx/activity/q;)V
    .locals 1

    const-string v0, "<this>"

    invoke-static {p0, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "onBackPressedDispatcherOwner"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const v0, 0x7f0a0640

    invoke-virtual {p0, v0, p1}, Landroid/view/View;->setTag(ILjava/lang/Object;)V

    return-void
.end method

.method public static n(Landroidx/recyclerview/widget/p2;Landroidx/recyclerview/widget/a1;Landroid/view/View;Landroid/view/View;Landroidx/recyclerview/widget/x1;Z)I
    .locals 0

    invoke-virtual {p4}, Landroidx/recyclerview/widget/x1;->A()I

    move-result p4

    if-eqz p4, :cond_2

    invoke-virtual {p0}, Landroidx/recyclerview/widget/p2;->b()I

    move-result p0

    if-eqz p0, :cond_2

    if-eqz p2, :cond_2

    if-nez p3, :cond_0

    goto :goto_0

    :cond_0
    if-nez p5, :cond_1

    invoke-static {p2}, Landroidx/recyclerview/widget/x1;->K(Landroid/view/View;)I

    move-result p0

    invoke-static {p3}, Landroidx/recyclerview/widget/x1;->K(Landroid/view/View;)I

    move-result p1

    sub-int/2addr p0, p1

    invoke-static {p0}, Ljava/lang/Math;->abs(I)I

    move-result p0

    add-int/lit8 p0, p0, 0x1

    return p0

    :cond_1
    invoke-virtual {p1, p3}, Landroidx/recyclerview/widget/a1;->d(Landroid/view/View;)I

    move-result p0

    invoke-virtual {p1, p2}, Landroidx/recyclerview/widget/a1;->f(Landroid/view/View;)I

    move-result p2

    sub-int/2addr p0, p2

    invoke-virtual {p1}, Landroidx/recyclerview/widget/a1;->k()I

    move-result p1

    invoke-static {p1, p0}, Ljava/lang/Math;->min(II)I

    move-result p0

    return p0

    :cond_2
    :goto_0
    const/4 p0, 0x0

    return p0
.end method

.method public static n0(I)V
    .locals 1

    sget-object v0, Lk9/a;->m:Lzj/a;

    if-nez v0, :cond_0

    const-string p0, "setCollapseWindow"

    invoke-static {p0}, Lk9/a;->u0(Ljava/lang/String;)V

    return-void

    :cond_0
    invoke-interface {v0, p0}, Lzj/a;->setCollapseWindow(I)V

    return-void
.end method

.method public static o(Landroidx/recyclerview/widget/p2;Landroidx/recyclerview/widget/a1;Landroid/view/View;Landroid/view/View;Landroidx/recyclerview/widget/x1;ZZ)I
    .locals 3

    invoke-virtual {p4}, Landroidx/recyclerview/widget/x1;->A()I

    move-result p4

    const/4 v0, 0x0

    if-eqz p4, :cond_3

    invoke-virtual {p0}, Landroidx/recyclerview/widget/p2;->b()I

    move-result p4

    if-eqz p4, :cond_3

    if-eqz p2, :cond_3

    if-nez p3, :cond_0

    goto :goto_1

    :cond_0
    invoke-static {p2}, Landroidx/recyclerview/widget/x1;->K(Landroid/view/View;)I

    move-result p4

    invoke-static {p3}, Landroidx/recyclerview/widget/x1;->K(Landroid/view/View;)I

    move-result v1

    invoke-static {p4, v1}, Ljava/lang/Math;->min(II)I

    move-result p4

    invoke-static {p2}, Landroidx/recyclerview/widget/x1;->K(Landroid/view/View;)I

    move-result v1

    invoke-static {p3}, Landroidx/recyclerview/widget/x1;->K(Landroid/view/View;)I

    move-result v2

    invoke-static {v1, v2}, Ljava/lang/Math;->max(II)I

    move-result v1

    if-eqz p6, :cond_1

    invoke-virtual {p0}, Landroidx/recyclerview/widget/p2;->b()I

    move-result p0

    sub-int/2addr p0, v1

    add-int/lit8 p0, p0, -0x1

    invoke-static {v0, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    goto :goto_0

    :cond_1
    invoke-static {v0, p4}, Ljava/lang/Math;->max(II)I

    move-result p0

    :goto_0
    if-nez p5, :cond_2

    return p0

    :cond_2
    invoke-virtual {p1, p3}, Landroidx/recyclerview/widget/a1;->d(Landroid/view/View;)I

    move-result p4

    invoke-virtual {p1, p2}, Landroidx/recyclerview/widget/a1;->f(Landroid/view/View;)I

    move-result p5

    sub-int/2addr p4, p5

    invoke-static {p4}, Ljava/lang/Math;->abs(I)I

    move-result p4

    invoke-static {p2}, Landroidx/recyclerview/widget/x1;->K(Landroid/view/View;)I

    move-result p5

    invoke-static {p3}, Landroidx/recyclerview/widget/x1;->K(Landroid/view/View;)I

    move-result p3

    sub-int/2addr p5, p3

    invoke-static {p5}, Ljava/lang/Math;->abs(I)I

    move-result p3

    add-int/lit8 p3, p3, 0x1

    int-to-float p4, p4

    int-to-float p3, p3

    div-float/2addr p4, p3

    int-to-float p0, p0

    mul-float/2addr p0, p4

    invoke-virtual {p1}, Landroidx/recyclerview/widget/a1;->j()I

    move-result p3

    invoke-virtual {p1, p2}, Landroidx/recyclerview/widget/a1;->f(Landroid/view/View;)I

    move-result p1

    sub-int/2addr p3, p1

    int-to-float p1, p3

    add-float/2addr p0, p1

    invoke-static {p0}, Ljava/lang/Math;->round(F)I

    move-result p0

    return p0

    :cond_3
    :goto_1
    return v0
.end method

.method public static o0(Landroid/view/Window;Z)V
    .locals 1

    invoke-virtual {p0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    new-instance v0, Ly0/z1;

    invoke-direct {v0, p0}, Ly0/z1;-><init>(Landroid/view/Window;)V

    invoke-virtual {v0, p1}, Lw6/e;->m(Z)V

    return-void
.end method

.method public static p(Landroidx/recyclerview/widget/p2;Landroidx/recyclerview/widget/a1;Landroid/view/View;Landroid/view/View;Landroidx/recyclerview/widget/x1;Z)I
    .locals 0

    invoke-virtual {p4}, Landroidx/recyclerview/widget/x1;->A()I

    move-result p4

    if-eqz p4, :cond_2

    invoke-virtual {p0}, Landroidx/recyclerview/widget/p2;->b()I

    move-result p4

    if-eqz p4, :cond_2

    if-eqz p2, :cond_2

    if-nez p3, :cond_0

    goto :goto_0

    :cond_0
    if-nez p5, :cond_1

    invoke-virtual {p0}, Landroidx/recyclerview/widget/p2;->b()I

    move-result p0

    return p0

    :cond_1
    invoke-virtual {p1, p3}, Landroidx/recyclerview/widget/a1;->d(Landroid/view/View;)I

    move-result p4

    invoke-virtual {p1, p2}, Landroidx/recyclerview/widget/a1;->f(Landroid/view/View;)I

    move-result p1

    sub-int/2addr p4, p1

    invoke-static {p2}, Landroidx/recyclerview/widget/x1;->K(Landroid/view/View;)I

    move-result p1

    invoke-static {p3}, Landroidx/recyclerview/widget/x1;->K(Landroid/view/View;)I

    move-result p2

    sub-int/2addr p1, p2

    invoke-static {p1}, Ljava/lang/Math;->abs(I)I

    move-result p1

    add-int/lit8 p1, p1, 0x1

    int-to-float p2, p4

    int-to-float p1, p1

    div-float/2addr p2, p1

    invoke-virtual {p0}, Landroidx/recyclerview/widget/p2;->b()I

    move-result p0

    int-to-float p0, p0

    mul-float/2addr p2, p0

    float-to-int p0, p2

    return p0

    :cond_2
    :goto_0
    const/4 p0, 0x0

    return p0
.end method

.method public static p0(I)V
    .locals 1

    sget-object v0, Lk9/a;->m:Lzj/a;

    if-nez v0, :cond_0

    const-string p0, "setMarginSettingView"

    invoke-static {p0}, Lk9/a;->u0(Ljava/lang/String;)V

    return-void

    :cond_0
    invoke-interface {v0, p0}, Lzj/a;->setMarginSettingView(I)V

    return-void
.end method

.method public static q(F)F
    .locals 2

    const/high16 v0, 0x40200000    # 2.5f

    div-float/2addr p0, v0

    float-to-int p0, p0

    int-to-float p0, p0

    mul-float/2addr p0, v0

    const/high16 v0, 0x43870000    # 270.0f

    sub-float/2addr p0, v0

    const/high16 v0, 0x43b40000    # 360.0f

    add-float/2addr p0, v0

    rem-float/2addr p0, v0

    const/high16 v1, 0x44b40000    # 1440.0f

    mul-float/2addr p0, v1

    div-float/2addr p0, v0

    return p0
.end method

.method public static q0(Landroid/view/View;Lw6/h;)V
    .locals 3

    iget-object v0, p1, Lw6/h;->e:Lw6/g;

    iget-object v0, v0, Lw6/g;->b:Lo6/a;

    if-eqz v0, :cond_0

    iget-boolean v0, v0, Lo6/a;->a:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    if-eqz v0, :cond_2

    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object p0

    const/4 v0, 0x0

    :goto_1
    instance-of v1, p0, Landroid/view/View;

    if-eqz v1, :cond_1

    move-object v1, p0

    check-cast v1, Landroid/view/View;

    sget-object v2, Ly0/y0;->a:Ljava/util/WeakHashMap;

    invoke-static {v1}, Ly0/q0;->i(Landroid/view/View;)F

    move-result v1

    add-float/2addr v0, v1

    invoke-interface {p0}, Landroid/view/ViewParent;->getParent()Landroid/view/ViewParent;

    move-result-object p0

    goto :goto_1

    :cond_1
    iget-object p0, p1, Lw6/h;->e:Lw6/g;

    iget v1, p0, Lw6/g;->m:F

    cmpl-float v1, v1, v0

    if-eqz v1, :cond_2

    iput v0, p0, Lw6/g;->m:F

    invoke-virtual {p1}, Lw6/h;->n()V

    :cond_2
    return-void
.end method

.method public static r(Landroidx/recyclerview/widget/RecyclerView;Landroid/view/View;)Landroid/animation/ObjectAnimator;
    .locals 8

    const-string v0, "rv"

    invoke-static {p0, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "view"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0}, Landroidx/recyclerview/widget/RecyclerView;->getLayoutManager()Landroidx/recyclerview/widget/x1;

    move-result-object p0

    const/4 v0, 0x0

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Landroidx/recyclerview/widget/x1;->h()Z

    move-result p0

    goto :goto_0

    :cond_0
    move p0, v0

    :goto_0
    if-eqz p0, :cond_1

    sget-object v1, Landroid/view/View;->TRANSLATION_Y:Landroid/util/Property;

    goto :goto_1

    :cond_1
    sget-object v1, Landroid/view/View;->TRANSLATION_X:Landroid/util/Property;

    :goto_1
    if-eqz p0, :cond_2

    invoke-virtual {p1}, Landroid/view/View;->getHeight()I

    move-result p0

    goto :goto_2

    :cond_2
    invoke-virtual {p1}, Landroid/view/View;->getWidth()I

    move-result p0

    :goto_2
    neg-int p0, p0

    const/4 v2, 0x2

    new-array v3, v2, [Landroid/animation/PropertyValuesHolder;

    sget-object v4, Landroid/view/View;->ALPHA:Landroid/util/Property;

    new-array v5, v2, [F

    invoke-virtual {p1}, Landroid/view/View;->getAlpha()F

    move-result v6

    aput v6, v5, v0

    const/4 v6, 0x1

    const/4 v7, 0x0

    aput v7, v5, v6

    invoke-static {v4, v5}, Landroid/animation/PropertyValuesHolder;->ofFloat(Landroid/util/Property;[F)Landroid/animation/PropertyValuesHolder;

    move-result-object v4

    aput-object v4, v3, v0

    new-array v2, v2, [F

    aput v7, v2, v0

    int-to-float p0, p0

    aput p0, v2, v6

    invoke-static {v1, v2}, Landroid/animation/PropertyValuesHolder;->ofFloat(Landroid/util/Property;[F)Landroid/animation/PropertyValuesHolder;

    move-result-object p0

    aput-object p0, v3, v6

    invoke-static {p1, v3}, Landroid/animation/ObjectAnimator;->ofPropertyValuesHolder(Ljava/lang/Object;[Landroid/animation/PropertyValuesHolder;)Landroid/animation/ObjectAnimator;

    move-result-object p0

    const-string p1, "ofPropertyValuesHolder(\n\u2026rans.toFloat())\n        )"

    invoke-static {p0, p1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    const-wide/16 v0, 0x12c

    invoke-virtual {p0, v0, v1}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    sget-object p1, Lje/b;->a:Landroid/view/animation/PathInterpolator;

    invoke-virtual {p0, p1}, Landroid/animation/Animator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    return-object p0
.end method

.method public static r0(Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;)V
    .locals 0

    sput-object p0, Lk9/a;->m:Lzj/a;

    return-void
.end method

.method public static s(I)Lg/b;
    .locals 1

    if-eqz p0, :cond_1

    const/4 v0, 0x1

    if-eq p0, v0, :cond_0

    new-instance p0, Lw6/j;

    invoke-direct {p0}, Lw6/j;-><init>()V

    return-object p0

    :cond_0
    new-instance p0, Lw6/d;

    invoke-direct {p0}, Lw6/d;-><init>()V

    return-object p0

    :cond_1
    new-instance p0, Lw6/j;

    invoke-direct {p0}, Lw6/j;-><init>()V

    return-object p0
.end method

.method public static s0(I)V
    .locals 1

    sget-object v0, Lk9/a;->m:Lzj/a;

    if-nez v0, :cond_0

    const-string p0, "setVisibilitySettingView"

    invoke-static {p0}, Lk9/a;->u0(Ljava/lang/String;)V

    return-void

    :cond_0
    invoke-interface {v0, p0}, Lzj/a;->setVisibilitySettingView(I)V

    return-void
.end method

.method public static t()Lw6/e;
    .locals 2

    new-instance v0, Lw6/e;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lw6/e;-><init>(I)V

    return-object v0
.end method

.method public static t0(Landroid/view/View;)Z
    .locals 5

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    :cond_0
    instance-of v1, p0, Le7/e;

    if-eqz v1, :cond_1

    check-cast p0, Le7/e;

    invoke-virtual {p0}, Le7/e;->i()Z

    move-result p0

    return p0

    :cond_1
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-static {p0}, Lh7/c;->a(Landroid/content/Context;)Lh7/c;

    move-result-object v1

    invoke-virtual {v1}, Lh7/c;->l()Z

    move-result v1

    if-nez v1, :cond_2

    goto :goto_1

    :cond_2
    const/4 v1, 0x0

    :try_start_0
    invoke-static {p0}, Le7/e;->g(Landroid/content/Context;)Landroid/app/Activity;

    move-result-object v2
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/ClassCastException; {:try_start_0 .. :try_end_0} :catch_1

    if-eqz v2, :cond_4

    const v3, 0x7f0a0578

    :try_start_1
    invoke-virtual {v2, v3}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v3

    if-eqz v3, :cond_3

    invoke-virtual {v3}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    check-cast v1, Lcom/google/android/setupcompat/internal/TemplateLayout;

    :cond_3
    instance-of v3, v1, Le7/e;

    if-eqz v3, :cond_4

    check-cast v1, Le7/e;

    invoke-virtual {v1}, Le7/e;->i()Z

    move-result v0
    :try_end_1
    .catch Ljava/lang/IllegalArgumentException; {:try_start_1 .. :try_end_1} :catch_0
    .catch Ljava/lang/ClassCastException; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_1

    :catch_0
    :cond_4
    move-object v1, v2

    :catch_1
    if-eqz v1, :cond_5

    invoke-virtual {v1}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object v1

    invoke-static {v1}, Lk9/a;->U(Landroid/content/Intent;)Z

    move-result v1

    goto :goto_0

    :cond_5
    move v1, v0

    :goto_0
    const/4 v2, 0x1

    new-array v3, v2, [I

    const v4, 0x7f040526

    aput v4, v3, v0

    invoke-virtual {p0, v3}, Landroid/content/Context;->obtainStyledAttributes([I)Landroid/content/res/TypedArray;

    move-result-object p0

    invoke-virtual {p0, v0, v2}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result v3

    invoke-virtual {p0}, Landroid/content/res/TypedArray;->recycle()V

    if-nez v1, :cond_6

    if-eqz v3, :cond_7

    :cond_6
    move v0, v2

    :cond_7
    :goto_1
    return v0
.end method

.method public static u(Landroid/content/Context;Ljava/lang/String;Landroid/os/UserHandle;)Landroid/content/Context;
    .locals 7

    const/4 v0, 0x3

    new-array v1, v0, [Ljava/lang/Class;

    const-class v2, Ljava/lang/String;

    const/4 v3, 0x0

    aput-object v2, v1, v3

    sget-object v2, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x1

    aput-object v2, v1, v4

    const/4 v2, 0x2

    const-class v5, Landroid/os/UserHandle;

    aput-object v5, v1, v2

    const-class v5, Landroid/content/Context;

    const-string v6, "hidden_createPackageContextAsUser"

    invoke-static {v5, v6, v1}, Lk9/c;->C(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    if-eqz v1, :cond_0

    new-array v0, v0, [Ljava/lang/Object;

    aput-object p1, v0, v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    aput-object p1, v0, v4

    aput-object p2, v0, v2

    invoke-static {p0, v1, v0}, Lk9/c;->m0(Ljava/lang/Object;Ljava/lang/reflect/Method;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    instance-of p1, p0, Landroid/content/Context;

    if-eqz p1, :cond_0

    check-cast p0, Landroid/content/Context;

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public static u0(Ljava/lang/String;)V
    .locals 1

    const-string v0, " : UI controller not available"

    invoke-virtual {p0, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "Edge.CocktailBarUiControllerWrapper"

    invoke-static {v0, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public static v(Landroid/content/Context;I)F
    .locals 1

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    int-to-float p1, p1

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    const/4 v0, 0x1

    invoke-static {v0, p1, p0}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result p0

    return p0
.end method

.method public static v0(Landroid/graphics/drawable/Drawable;III)Landroid/graphics/Bitmap;
    .locals 6

    and-int/lit8 v0, p3, 0x1

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I

    move-result p1

    :cond_0
    and-int/lit8 p3, p3, 0x2

    if-eqz p3, :cond_1

    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I

    move-result p2

    :cond_1
    const-string p3, "<this>"

    invoke-static {p0, p3}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    instance-of p3, p0, Landroid/graphics/drawable/BitmapDrawable;

    const-string v0, "bitmap"

    if-eqz p3, :cond_4

    check-cast p0, Landroid/graphics/drawable/BitmapDrawable;

    invoke-virtual {p0}, Landroid/graphics/drawable/BitmapDrawable;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object p3

    if-eqz p3, :cond_3

    invoke-virtual {p0}, Landroid/graphics/drawable/BitmapDrawable;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object p3

    invoke-virtual {p3}, Landroid/graphics/Bitmap;->getWidth()I

    move-result p3

    if-ne p1, p3, :cond_2

    invoke-virtual {p0}, Landroid/graphics/drawable/BitmapDrawable;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object p3

    invoke-virtual {p3}, Landroid/graphics/Bitmap;->getHeight()I

    move-result p3

    if-ne p2, p3, :cond_2

    invoke-virtual {p0}, Landroid/graphics/drawable/BitmapDrawable;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object p0

    invoke-static {p0, v0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    goto :goto_0

    :cond_2
    invoke-virtual {p0}, Landroid/graphics/drawable/BitmapDrawable;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object p0

    const/4 p3, 0x1

    invoke-static {p0, p1, p2, p3}, Landroid/graphics/Bitmap;->createScaledBitmap(Landroid/graphics/Bitmap;IIZ)Landroid/graphics/Bitmap;

    move-result-object p0

    const-string p1, "createScaledBitmap(bitmap, width, height, true)"

    invoke-static {p0, p1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    goto :goto_0

    :cond_3
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "bitmap is null"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_4
    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->getBounds()Landroid/graphics/Rect;

    move-result-object p3

    const-string v1, "bounds"

    invoke-static {p3, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iget v1, p3, Landroid/graphics/Rect;->left:I

    iget v2, p3, Landroid/graphics/Rect;->top:I

    iget v3, p3, Landroid/graphics/Rect;->right:I

    iget p3, p3, Landroid/graphics/Rect;->bottom:I

    sget-object v4, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {p1, p2, v4}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v4

    const/4 v5, 0x0

    invoke-virtual {p0, v5, v5, p1, p2}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    new-instance p1, Landroid/graphics/Canvas;

    invoke-direct {p1, v4}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    invoke-virtual {p0, p1}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    invoke-virtual {p0, v1, v2, v3, p3}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    invoke-static {v4, v0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    move-object p0, v4

    :goto_0
    return-object p0
.end method

.method public static w()V
    .locals 1

    sget v0, Lk9/a;->e:I

    if-lez v0, :cond_0

    add-int/lit8 v0, v0, -0x1

    sput v0, Lk9/a;->e:I

    :cond_0
    return-void
.end method

.method public static final w0(Ljava/lang/String;Ly3/n;)Z
    .locals 1

    const-string v0, "ReflectionGuard"

    :try_start_0
    invoke-virtual {p1}, Ly3/n;->invoke()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-nez p1, :cond_0

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catch Ljava/lang/ClassNotFoundException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/NoSuchMethodException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    const-string p1, "NoSuchMethod: "

    invoke-virtual {p1, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    :catch_1
    const-string p1, "ClassNotFound: "

    invoke-virtual {p1, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_0
    const/4 p1, 0x0

    :cond_0
    :goto_1
    return p1
.end method

.method public static x(Ljava/lang/Object;Ljava/lang/Object;)Z
    .locals 0

    if-eq p0, p1, :cond_1

    if-eqz p0, :cond_0

    invoke-virtual {p0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p0, 0x1

    :goto_1
    return p0
.end method

.method public static x0(Landroid/content/Context;Landroid/util/AttributeSet;II)Landroid/content/Context;
    .locals 2

    sget-object v0, Lk9/a;->l:[I

    invoke-virtual {p0, p1, v0, p2, p3}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[III)Landroid/content/res/TypedArray;

    move-result-object p2

    const/4 p3, 0x0

    invoke-virtual {p2, p3, p3}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result v0

    invoke-virtual {p2}, Landroid/content/res/TypedArray;->recycle()V

    instance-of p2, p0, Lj/f;

    const/4 v1, 0x1

    if-eqz p2, :cond_0

    move-object p2, p0

    check-cast p2, Lj/f;

    iget p2, p2, Lj/f;->a:I

    if-ne p2, v0, :cond_0

    move p2, v1

    goto :goto_0

    :cond_0
    move p2, p3

    :goto_0
    if-eqz v0, :cond_4

    if-eqz p2, :cond_1

    goto :goto_2

    :cond_1
    new-instance p2, Lj/f;

    invoke-direct {p2, p0, v0}, Lj/f;-><init>(Landroid/content/Context;I)V

    sget-object v0, Lk9/a;->k:[I

    invoke-virtual {p0, p1, v0}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object p0

    invoke-virtual {p0, p3, p3}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result p1

    invoke-virtual {p0, v1, p3}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result p3

    invoke-virtual {p0}, Landroid/content/res/TypedArray;->recycle()V

    if-eqz p1, :cond_2

    goto :goto_1

    :cond_2
    move p1, p3

    :goto_1
    if-eqz p1, :cond_3

    invoke-virtual {p2}, Lj/f;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object p0

    invoke-virtual {p0, p1, v1}, Landroid/content/res/Resources$Theme;->applyStyle(IZ)V

    :cond_3
    return-object p2

    :cond_4
    :goto_2
    return-object p0
.end method

.method public static y(FII)I
    .locals 7

    if-ne p1, p2, :cond_0

    return p1

    :cond_0
    shr-int/lit8 v0, p1, 0x18

    and-int/lit16 v0, v0, 0xff

    int-to-float v0, v0

    const/high16 v1, 0x437f0000    # 255.0f

    div-float/2addr v0, v1

    shr-int/lit8 v2, p1, 0x10

    and-int/lit16 v2, v2, 0xff

    int-to-float v2, v2

    div-float/2addr v2, v1

    shr-int/lit8 v3, p1, 0x8

    and-int/lit16 v3, v3, 0xff

    int-to-float v3, v3

    div-float/2addr v3, v1

    and-int/lit16 p1, p1, 0xff

    int-to-float p1, p1

    div-float/2addr p1, v1

    shr-int/lit8 v4, p2, 0x18

    and-int/lit16 v4, v4, 0xff

    int-to-float v4, v4

    div-float/2addr v4, v1

    shr-int/lit8 v5, p2, 0x10

    and-int/lit16 v5, v5, 0xff

    int-to-float v5, v5

    div-float/2addr v5, v1

    shr-int/lit8 v6, p2, 0x8

    and-int/lit16 v6, v6, 0xff

    int-to-float v6, v6

    div-float/2addr v6, v1

    and-int/lit16 p2, p2, 0xff

    int-to-float p2, p2

    div-float/2addr p2, v1

    invoke-static {v2}, Lk9/a;->a(F)F

    move-result v2

    invoke-static {v3}, Lk9/a;->a(F)F

    move-result v3

    invoke-static {p1}, Lk9/a;->a(F)F

    move-result p1

    invoke-static {v5}, Lk9/a;->a(F)F

    move-result v5

    invoke-static {v6}, Lk9/a;->a(F)F

    move-result v6

    invoke-static {p2}, Lk9/a;->a(F)F

    move-result p2

    invoke-static {v4, v0, p0, v0}, Lcom/honeyspace/ui/common/parser/a;->c(FFFF)F

    move-result v0

    invoke-static {v5, v2, p0, v2}, Lcom/honeyspace/ui/common/parser/a;->c(FFFF)F

    move-result v2

    invoke-static {v6, v3, p0, v3}, Lcom/honeyspace/ui/common/parser/a;->c(FFFF)F

    move-result v3

    invoke-static {p2, p1, p0, p1}, Lcom/honeyspace/ui/common/parser/a;->c(FFFF)F

    move-result p0

    mul-float/2addr v0, v1

    invoke-static {v2}, Lk9/a;->b(F)F

    move-result p1

    mul-float/2addr p1, v1

    invoke-static {v3}, Lk9/a;->b(F)F

    move-result p2

    mul-float/2addr p2, v1

    invoke-static {p0}, Lk9/a;->b(F)F

    move-result p0

    mul-float/2addr p0, v1

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    shl-int/lit8 v0, v0, 0x18

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    shl-int/lit8 p1, p1, 0x10

    or-int/2addr p1, v0

    invoke-static {p2}, Ljava/lang/Math;->round(F)I

    move-result p2

    shl-int/lit8 p2, p2, 0x8

    or-int/2addr p1, p2

    invoke-static {p0}, Ljava/lang/Math;->round(F)I

    move-result p0

    or-int/2addr p0, p1

    return p0
.end method

.method public static z()V
    .locals 1

    sget-object v0, Lk9/a;->m:Lzj/a;

    if-nez v0, :cond_0

    const-string v0, "expandTray"

    invoke-static {v0}, Lk9/a;->u0(Ljava/lang/String;)V

    return-void

    :cond_0
    invoke-interface {v0}, Lzj/a;->expandTray()V

    return-void
.end method
