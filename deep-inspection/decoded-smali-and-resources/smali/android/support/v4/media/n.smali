.class public final Landroid/support/v4/media/n;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lu0/c;
.implements Ly0/x;
.implements Lm6/h;
.implements Lo7/a;
.implements Lcom/google/gson/internal/m;


# static fields
.field public static j:Landroid/support/v4/media/n;


# instance fields
.field public final synthetic e:I

.field public h:Ljava/lang/Object;

.field public i:Ljava/lang/Object;


# direct methods
.method public constructor <init>(II)V
    .locals 3

    const/4 v0, 0x4

    iput v0, p0, Landroid/support/v4/media/n;->e:I

    .line 44
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x2

    new-array v1, v0, [I

    const/4 v2, 0x0

    aput p1, v1, v2

    const/4 p1, 0x1

    aput p2, v1, p1

    .line 45
    iput-object v1, p0, Landroid/support/v4/media/n;->h:Ljava/lang/Object;

    new-array p1, v0, [F

    .line 46
    fill-array-data p1, :array_0

    iput-object p1, p0, Landroid/support/v4/media/n;->i:Ljava/lang/Object;

    return-void

    nop

    :array_0
    .array-data 4
        0x0
        0x3f800000    # 1.0f
    .end array-data
.end method

.method public constructor <init>(III)V
    .locals 3

    const/4 v0, 0x4

    iput v0, p0, Landroid/support/v4/media/n;->e:I

    .line 47
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x3

    new-array v1, v0, [I

    const/4 v2, 0x0

    aput p1, v1, v2

    const/4 p1, 0x1

    aput p2, v1, p1

    const/4 p1, 0x2

    aput p3, v1, p1

    .line 48
    iput-object v1, p0, Landroid/support/v4/media/n;->h:Ljava/lang/Object;

    new-array p1, v0, [F

    .line 49
    fill-array-data p1, :array_0

    iput-object p1, p0, Landroid/support/v4/media/n;->i:Ljava/lang/Object;

    return-void

    :array_0
    .array-data 4
        0x0
        0x3f000000    # 0.5f
        0x3f800000    # 1.0f
    .end array-data
.end method

.method public synthetic constructor <init>(ILandroid/support/v4/media/e;)V
    .locals 0

    .line 1
    iput p1, p0, Landroid/support/v4/media/n;->e:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(ILjava/lang/Object;)V
    .locals 0

    iput p1, p0, Landroid/support/v4/media/n;->e:I

    const/16 p2, 0xe

    if-eq p1, p2, :cond_2

    const/16 p2, 0x12

    if-eq p1, p2, :cond_1

    const/16 p2, 0x18

    if-eq p1, p2, :cond_0

    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 17
    new-instance p1, Ljava/util/concurrent/atomic/AtomicReference;

    .line 18
    sget-object p2, Lt5/f;->n:Lr/d;

    .line 19
    invoke-direct {p1, p2}, Ljava/util/concurrent/atomic/AtomicReference;-><init>(Ljava/lang/Object;)V

    iput-object p1, p0, Landroid/support/v4/media/n;->h:Ljava/lang/Object;

    .line 20
    new-instance p1, Ljava/lang/Object;

    invoke-direct {p1}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroid/support/v4/media/n;->i:Ljava/lang/Object;

    return-void

    .line 21
    :cond_0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string p1, "Unknown"

    .line 22
    iput-object p1, p0, Landroid/support/v4/media/n;->h:Ljava/lang/Object;

    .line 23
    iput-object p1, p0, Landroid/support/v4/media/n;->i:Ljava/lang/Object;

    return-void

    .line 24
    :cond_1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 25
    new-instance p1, Landroid/graphics/Rect;

    invoke-direct {p1}, Landroid/graphics/Rect;-><init>()V

    iput-object p1, p0, Landroid/support/v4/media/n;->h:Ljava/lang/Object;

    .line 26
    new-instance p1, Landroid/graphics/Rect;

    invoke-direct {p1}, Landroid/graphics/Rect;-><init>()V

    iput-object p1, p0, Landroid/support/v4/media/n;->i:Ljava/lang/Object;

    return-void

    .line 27
    :cond_2
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 28
    new-instance p1, Landroidx/collection/c;

    invoke-direct {p1}, Landroidx/collection/c;-><init>()V

    iput-object p1, p0, Landroid/support/v4/media/n;->h:Ljava/lang/Object;

    .line 29
    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    iput-object p1, p0, Landroid/support/v4/media/n;->i:Ljava/lang/Object;

    return-void
.end method

.method public synthetic constructor <init>(ILjava/lang/Object;Ljava/lang/Object;)V
    .locals 0

    .line 2
    iput p1, p0, Landroid/support/v4/media/n;->e:I

    iput-object p2, p0, Landroid/support/v4/media/n;->h:Ljava/lang/Object;

    iput-object p3, p0, Landroid/support/v4/media/n;->i:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    const/16 v0, 0x1d

    iput v0, p0, Landroid/support/v4/media/n;->e:I

    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 4
    new-instance v0, Landroid/util/ArrayMap;

    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    iput-object v0, p0, Landroid/support/v4/media/n;->i:Ljava/lang/Object;

    .line 5
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Landroid/support/v4/media/n;->h:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(Landroid/net/Uri;Ljava/lang/String;)V
    .locals 1

    const/16 v0, 0x1b

    iput v0, p0, Landroid/support/v4/media/n;->e:I

    const-string v0, "uri"

    .line 6
    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 7
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroid/support/v4/media/n;->h:Ljava/lang/Object;

    iput-object p2, p0, Landroid/support/v4/media/n;->i:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(Landroid/os/IBinder;Landroid/os/Bundle;)V
    .locals 1

    const/4 v0, 0x0

    iput v0, p0, Landroid/support/v4/media/n;->e:I

    .line 63
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 64
    new-instance v0, Landroid/os/Messenger;

    invoke-direct {v0, p1}, Landroid/os/Messenger;-><init>(Landroid/os/IBinder;)V

    iput-object v0, p0, Landroid/support/v4/media/n;->h:Ljava/lang/Object;

    .line 65
    iput-object p2, p0, Landroid/support/v4/media/n;->i:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(Landroid/widget/EditText;)V
    .locals 1

    const/4 v0, 0x1

    iput v0, p0, Landroid/support/v4/media/n;->e:I

    .line 30
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 31
    iput-object p1, p0, Landroid/support/v4/media/n;->h:Ljava/lang/Object;

    .line 32
    new-instance v0, Ll1/b;

    invoke-direct {v0, p1}, Ll1/b;-><init>(Landroid/widget/EditText;)V

    iput-object v0, p0, Landroid/support/v4/media/n;->i:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(Landroid/widget/LinearLayout;)V
    .locals 1

    const/4 v0, 0x6

    iput v0, p0, Landroid/support/v4/media/n;->e:I

    .line 50
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 51
    new-instance v0, Ljava/util/LinkedList;

    invoke-direct {v0}, Ljava/util/LinkedList;-><init>()V

    iput-object v0, p0, Landroid/support/v4/media/n;->i:Ljava/lang/Object;

    .line 52
    iput-object p1, p0, Landroid/support/v4/media/n;->h:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(Landroidx/cardview/widget/CardView;)V
    .locals 1

    const/4 v0, 0x2

    iput v0, p0, Landroid/support/v4/media/n;->e:I

    .line 60
    iput-object p1, p0, Landroid/support/v4/media/n;->i:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(Landroidx/recyclerview/widget/v1;)V
    .locals 1

    const/16 v0, 0xa

    iput v0, p0, Landroid/support/v4/media/n;->e:I

    .line 35
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 36
    iput-object p1, p0, Landroid/support/v4/media/n;->h:Ljava/lang/Object;

    .line 37
    new-instance p1, Landroidx/recyclerview/widget/f3;

    const/4 v0, 0x0

    invoke-direct {p1, v0}, Landroidx/recyclerview/widget/f3;-><init>(I)V

    iput-object p1, p0, Landroid/support/v4/media/n;->i:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(Landroidx/viewpager/widget/ViewPager;)V
    .locals 1

    const/16 v0, 0xd

    iput v0, p0, Landroid/support/v4/media/n;->e:I

    .line 61
    iput-object p1, p0, Landroid/support/v4/media/n;->i:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 62
    new-instance p1, Landroid/graphics/Rect;

    invoke-direct {p1}, Landroid/graphics/Rect;-><init>()V

    iput-object p1, p0, Landroid/support/v4/media/n;->h:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(Lf7/h;)V
    .locals 1

    const/16 v0, 0x17

    iput v0, p0, Landroid/support/v4/media/n;->e:I

    const/4 v0, 0x0

    .line 59
    invoke-direct {p0, p1, v0}, Landroid/support/v4/media/n;-><init>(Lf7/h;Le7/c;)V

    return-void
.end method

.method public constructor <init>(Lf7/h;Le7/c;)V
    .locals 1

    const/16 v0, 0x17

    iput v0, p0, Landroid/support/v4/media/n;->e:I

    .line 54
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 55
    iput-object p1, p0, Landroid/support/v4/media/n;->h:Ljava/lang/Object;

    .line 56
    iput-object p2, p0, Landroid/support/v4/media/n;->i:Ljava/lang/Object;

    .line 57
    sget-object p0, Lf7/h;->j:Lf7/h;

    if-ne p1, p0, :cond_1

    if-eqz p2, :cond_0

    goto :goto_0

    .line 58
    :cond_0
    new-instance p0, Ljava/lang/NullPointerException;

    const-string p1, "CompatService cannot be null when state is connected"

    invoke-direct {p0, p1}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_1
    :goto_0
    return-void
.end method

.method public synthetic constructor <init>(Lf7/h;Le7/c;I)V
    .locals 0

    const/16 p3, 0x17

    iput p3, p0, Landroid/support/v4/media/n;->e:I

    .line 53
    invoke-direct {p0, p1, p2}, Landroid/support/v4/media/n;-><init>(Lf7/h;Le7/c;)V

    return-void
.end method

.method public synthetic constructor <init>(Ljava/lang/Object;Ljava/lang/Object;I)V
    .locals 0

    .line 8
    iput p3, p0, Landroid/support/v4/media/n;->e:I

    iput-object p1, p0, Landroid/support/v4/media/n;->i:Ljava/lang/Object;

    iput-object p2, p0, Landroid/support/v4/media/n;->h:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(Ljava/net/HttpURLConnection;)V
    .locals 1

    const/16 v0, 0x11

    iput v0, p0, Landroid/support/v4/media/n;->e:I

    .line 33
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroid/support/v4/media/n;->h:Ljava/lang/Object;

    const-string p1, "UpdateCheckTask"

    .line 34
    iput-object p1, p0, Landroid/support/v4/media/n;->i:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(Ljava/util/ArrayList;Ljava/util/ArrayList;)V
    .locals 4

    const/4 v0, 0x4

    iput v0, p0, Landroid/support/v4/media/n;->e:I

    .line 38
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 39
    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v0

    .line 40
    new-array v1, v0, [I

    iput-object v1, p0, Landroid/support/v4/media/n;->h:Ljava/lang/Object;

    .line 41
    new-array v1, v0, [F

    iput-object v1, p0, Landroid/support/v4/media/n;->i:Ljava/lang/Object;

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_0

    .line 42
    iget-object v2, p0, Landroid/support/v4/media/n;->h:Ljava/lang/Object;

    check-cast v2, [I

    invoke-virtual {p1, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    aput v3, v2, v1

    .line 43
    iget-object v2, p0, Landroid/support/v4/media/n;->i:Ljava/lang/Object;

    check-cast v2, [F

    invoke-virtual {p2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Float;

    invoke-virtual {v3}, Ljava/lang/Float;->floatValue()F

    move-result v3

    aput v3, v2, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public constructor <init>(Ljava/util/ArrayList;Lorg/json/JSONObject;)V
    .locals 1

    const/16 v0, 0x1c

    iput v0, p0, Landroid/support/v4/media/n;->e:I

    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    if-nez p2, :cond_0

    .line 13
    new-instance p2, Lorg/json/JSONObject;

    invoke-direct {p2}, Lorg/json/JSONObject;-><init>()V

    .line 14
    :cond_0
    iput-object p2, p0, Landroid/support/v4/media/n;->h:Ljava/lang/Object;

    .line 15
    iput-object p1, p0, Landroid/support/v4/media/n;->i:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(Ll2/e;)V
    .locals 1

    const/16 v0, 0x8

    iput v0, p0, Landroid/support/v4/media/n;->e:I

    .line 9
    iput-object p1, p0, Landroid/support/v4/media/n;->i:Ljava/lang/Object;

    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 11
    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    iput-object p1, p0, Landroid/support/v4/media/n;->h:Ljava/lang/Object;

    return-void
.end method

.method public static varargs m([Ljava/lang/String;)Landroid/support/v4/media/n;
    .locals 12

    :try_start_0
    array-length v0, p0

    new-array v0, v0, [Lxn/i;

    new-instance v1, Lxn/f;

    invoke-direct {v1}, Lxn/f;-><init>()V

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    array-length v4, p0

    if-ge v3, v4, :cond_7

    aget-object v4, p0, v3

    sget-object v5, Ll4/b;->k:[Ljava/lang/String;

    const/16 v6, 0x22

    invoke-virtual {v1, v6}, Lxn/f;->k0(I)V

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v7

    move v8, v2

    move v9, v8

    :goto_1
    if-ge v8, v7, :cond_5

    invoke-virtual {v4, v8}, Ljava/lang/String;->charAt(I)C

    move-result v10

    const/16 v11, 0x80

    if-ge v10, v11, :cond_0

    aget-object v10, v5, v10

    if-nez v10, :cond_2

    goto :goto_3

    :cond_0
    const/16 v11, 0x2028

    if-ne v10, v11, :cond_1

    const-string v10, "\\u2028"

    goto :goto_2

    :cond_1
    const/16 v11, 0x2029

    if-ne v10, v11, :cond_4

    const-string v10, "\\u2029"

    :cond_2
    :goto_2
    if-ge v9, v8, :cond_3

    invoke-virtual {v1, v9, v8, v4}, Lxn/f;->o0(IILjava/lang/String;)V

    :cond_3
    invoke-virtual {v10}, Ljava/lang/String;->length()I

    move-result v9

    invoke-virtual {v1, v2, v9, v10}, Lxn/f;->o0(IILjava/lang/String;)V

    add-int/lit8 v9, v8, 0x1

    :cond_4
    :goto_3
    add-int/lit8 v8, v8, 0x1

    goto :goto_1

    :cond_5
    if-ge v9, v7, :cond_6

    invoke-virtual {v1, v9, v7, v4}, Lxn/f;->o0(IILjava/lang/String;)V

    :cond_6
    invoke-virtual {v1, v6}, Lxn/f;->k0(I)V

    invoke-virtual {v1}, Lxn/f;->G()B

    new-instance v4, Lxn/i;
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1

    :try_start_1
    iget-wide v5, v1, Lxn/f;->h:J

    invoke-virtual {v1, v5, v6}, Lxn/f;->c0(J)[B

    move-result-object v5
    :try_end_1
    .catch Ljava/io/EOFException; {:try_start_1 .. :try_end_1} :catch_0
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_1

    :try_start_2
    invoke-direct {v4, v5}, Lxn/i;-><init>([B)V

    aput-object v4, v0, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :catch_0
    move-exception p0

    new-instance v0, Ljava/lang/AssertionError;

    invoke-direct {v0, p0}, Ljava/lang/AssertionError;-><init>(Ljava/lang/Object;)V

    throw v0

    :cond_7
    new-instance v1, Landroid/support/v4/media/n;

    invoke-virtual {p0}, [Ljava/lang/String;->clone()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [Ljava/lang/String;

    invoke-static {v0}, Lxn/n;->t([Lxn/i;)Lxn/n;

    move-result-object v0

    const/16 v2, 0x10

    invoke-direct {v1, v2, p0, v0}, Landroid/support/v4/media/n;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_1

    return-object v1

    :catch_1
    move-exception p0

    new-instance v0, Ljava/lang/AssertionError;

    invoke-direct {v0, p0}, Ljava/lang/AssertionError;-><init>(Ljava/lang/Object;)V

    throw v0
.end method

.method public static u(Ljava/lang/String;Z)Ljava/lang/String;
    .locals 4

    const-string v0, "VisibleUsingXml"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const-string v2, "Invisible"

    const-string v3, "Visible"

    if-nez v1, :cond_1

    invoke-virtual {v3, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    invoke-virtual {v2, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "Illegal visibility state: "

    invoke-static {v0, p0}, Landroid/support/v4/media/e;->q(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1
    :goto_0
    if-eqz p1, :cond_2

    invoke-virtual {v2, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    const-string p0, "Invisible_to_Visible"

    return-object p0

    :cond_2
    if-nez p1, :cond_4

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_3

    const-string p0, "VisibleUsingXml_to_Invisible"

    return-object p0

    :cond_3
    invoke-virtual {v3, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_4

    const-string p0, "Visible_to_Invisible"

    :cond_4
    return-object p0
.end method


# virtual methods
.method public final a()V
    .locals 2

    iget-object v0, p0, Landroid/support/v4/media/n;->h:Ljava/lang/Object;

    move-object v1, v0

    check-cast v1, [I

    if-eqz v1, :cond_0

    check-cast v0, [I

    const/4 v1, -0x1

    invoke-static {v0, v1}, Ljava/util/Arrays;->fill([II)V

    :cond_0
    const/4 v0, 0x0

    iput-object v0, p0, Landroid/support/v4/media/n;->i:Ljava/lang/Object;

    return-void
.end method

.method public final b(I)V
    .locals 4

    iget-object v0, p0, Landroid/support/v4/media/n;->h:Ljava/lang/Object;

    move-object v1, v0

    check-cast v1, [I

    const/4 v2, -0x1

    if-nez v1, :cond_0

    const/16 v0, 0xa

    invoke-static {p1, v0}, Ljava/lang/Math;->max(II)I

    move-result p1

    add-int/lit8 p1, p1, 0x1

    new-array p1, p1, [I

    iput-object p1, p0, Landroid/support/v4/media/n;->h:Ljava/lang/Object;

    check-cast p1, [I

    invoke-static {p1, v2}, Ljava/util/Arrays;->fill([II)V

    goto :goto_1

    :cond_0
    move-object v1, v0

    check-cast v1, [I

    array-length v1, v1

    if-lt p1, v1, :cond_2

    move-object v1, v0

    check-cast v1, [I

    check-cast v0, [I

    array-length v0, v0

    :goto_0
    if-gt v0, p1, :cond_1

    mul-int/lit8 v0, v0, 0x2

    goto :goto_0

    :cond_1
    new-array p1, v0, [I

    iput-object p1, p0, Landroid/support/v4/media/n;->h:Ljava/lang/Object;

    check-cast p1, [I

    array-length v0, v1

    const/4 v3, 0x0

    invoke-static {v1, v3, p1, v3, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iget-object p0, p0, Landroid/support/v4/media/n;->h:Ljava/lang/Object;

    move-object p1, p0

    check-cast p1, [I

    array-length v0, v1

    check-cast p0, [I

    array-length p0, p0

    invoke-static {p1, v0, p0, v2}, Ljava/util/Arrays;->fill([IIII)V

    :cond_2
    :goto_1
    return-void
.end method

.method public final c(IIII)Landroid/view/View;
    .locals 9

    iget-object v0, p0, Landroid/support/v4/media/n;->h:Ljava/lang/Object;

    check-cast v0, Landroidx/recyclerview/widget/g3;

    check-cast v0, Landroidx/recyclerview/widget/v1;

    iget v1, v0, Landroidx/recyclerview/widget/v1;->a:I

    iget-object v0, v0, Landroidx/recyclerview/widget/v1;->b:Landroidx/recyclerview/widget/x1;

    packed-switch v1, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    invoke-virtual {v0}, Landroidx/recyclerview/widget/x1;->H()I

    move-result v0

    goto :goto_1

    :goto_0
    invoke-virtual {v0}, Landroidx/recyclerview/widget/x1;->J()I

    move-result v0

    :goto_1
    iget-object v1, p0, Landroid/support/v4/media/n;->h:Ljava/lang/Object;

    check-cast v1, Landroidx/recyclerview/widget/g3;

    check-cast v1, Landroidx/recyclerview/widget/v1;

    invoke-virtual {v1}, Landroidx/recyclerview/widget/v1;->c()I

    move-result v1

    if-le p2, p1, :cond_0

    const/4 v2, 0x1

    goto :goto_2

    :cond_0
    const/4 v2, -0x1

    :goto_2
    const/4 v3, 0x0

    :goto_3
    if-eq p1, p2, :cond_3

    iget-object v4, p0, Landroid/support/v4/media/n;->h:Ljava/lang/Object;

    check-cast v4, Landroidx/recyclerview/widget/g3;

    check-cast v4, Landroidx/recyclerview/widget/v1;

    iget v5, v4, Landroidx/recyclerview/widget/v1;->a:I

    iget-object v4, v4, Landroidx/recyclerview/widget/v1;->b:Landroidx/recyclerview/widget/x1;

    packed-switch v5, :pswitch_data_1

    goto :goto_4

    :pswitch_1
    invoke-virtual {v4, p1}, Landroidx/recyclerview/widget/x1;->z(I)Landroid/view/View;

    move-result-object v4

    goto :goto_5

    :goto_4
    invoke-virtual {v4, p1}, Landroidx/recyclerview/widget/x1;->z(I)Landroid/view/View;

    move-result-object v4

    :goto_5
    iget-object v5, p0, Landroid/support/v4/media/n;->h:Ljava/lang/Object;

    check-cast v5, Landroidx/recyclerview/widget/g3;

    check-cast v5, Landroidx/recyclerview/widget/v1;

    invoke-virtual {v5, v4}, Landroidx/recyclerview/widget/v1;->b(Landroid/view/View;)I

    move-result v5

    iget-object v6, p0, Landroid/support/v4/media/n;->h:Ljava/lang/Object;

    check-cast v6, Landroidx/recyclerview/widget/g3;

    check-cast v6, Landroidx/recyclerview/widget/v1;

    invoke-virtual {v6, v4}, Landroidx/recyclerview/widget/v1;->a(Landroid/view/View;)I

    move-result v6

    iget-object v7, p0, Landroid/support/v4/media/n;->i:Ljava/lang/Object;

    move-object v8, v7

    check-cast v8, Landroidx/recyclerview/widget/f3;

    iput v0, v8, Landroidx/recyclerview/widget/f3;->b:I

    iput v1, v8, Landroidx/recyclerview/widget/f3;->c:I

    iput v5, v8, Landroidx/recyclerview/widget/f3;->d:I

    iput v6, v8, Landroidx/recyclerview/widget/f3;->e:I

    if-eqz p3, :cond_1

    move-object v5, v7

    check-cast v5, Landroidx/recyclerview/widget/f3;

    or-int/lit8 v6, p3, 0x0

    iput v6, v5, Landroidx/recyclerview/widget/f3;->a:I

    check-cast v7, Landroidx/recyclerview/widget/f3;

    invoke-virtual {v7}, Landroidx/recyclerview/widget/f3;->a()Z

    move-result v5

    if-eqz v5, :cond_1

    return-object v4

    :cond_1
    if-eqz p4, :cond_2

    iget-object v5, p0, Landroid/support/v4/media/n;->i:Ljava/lang/Object;

    move-object v6, v5

    check-cast v6, Landroidx/recyclerview/widget/f3;

    or-int/lit8 v7, p4, 0x0

    iput v7, v6, Landroidx/recyclerview/widget/f3;->a:I

    check-cast v5, Landroidx/recyclerview/widget/f3;

    invoke-virtual {v5}, Landroidx/recyclerview/widget/f3;->a()Z

    move-result v5

    if-eqz v5, :cond_2

    move-object v3, v4

    :cond_2
    add-int/2addr p1, v2

    goto :goto_3

    :cond_3
    return-object v3

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch

    :pswitch_data_1
    .packed-switch 0x0
        :pswitch_1
    .end packed-switch
.end method

.method public final d(Landroid/content/Context;)Landroid/graphics/drawable/Drawable;
    .locals 11

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, Landroid/support/v4/media/n;->h:Ljava/lang/Object;

    check-cast v0, Landroid/net/Uri;

    iget-object v1, p0, Landroid/support/v4/media/n;->i:Ljava/lang/Object;

    check-cast v1, Ljava/lang/String;

    const-string v2, "uri"

    invoke-static {v0, v2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0}, Landroid/net/Uri;->getScheme()Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x5

    const/4 v4, 0x6

    const/4 v5, 0x3

    const/4 v6, 0x2

    const/4 v7, 0x1

    const/4 v8, 0x0

    if-eqz v2, :cond_d

    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v9

    const-string v10, "file"

    sparse-switch v9, :sswitch_data_0

    goto/16 :goto_6

    :sswitch_0
    const-string v9, "content"

    invoke-virtual {v2, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_d

    goto :goto_0

    :sswitch_1
    const-string v0, "https"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    goto/16 :goto_6

    :sswitch_2
    const-string v0, "http"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    goto/16 :goto_6

    :cond_0
    const/4 v0, 0x7

    goto/16 :goto_7

    :sswitch_3
    invoke-virtual {v2, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_1

    goto/16 :goto_6

    :cond_1
    :goto_0
    const-string v2, "application/vnd.android.package-archive"

    if-nez v1, :cond_3

    invoke-virtual {v0}, Landroid/net/Uri;->getPath()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_2

    invoke-virtual {v0}, Landroid/net/Uri;->getScheme()Ljava/lang/String;

    move-result-object v1

    invoke-static {v10, v1}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-virtual {v0}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/webkit/MimeTypeMap;->getFileExtensionFromUrl(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {}, Landroid/webkit/MimeTypeMap;->getSingleton()Landroid/webkit/MimeTypeMap;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/webkit/MimeTypeMap;->getMimeTypeFromExtension(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v9

    if-eqz v9, :cond_3

    const-string v9, "apk"

    invoke-virtual {v0, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    move-object v1, v2

    goto :goto_1

    :cond_2
    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/content/ContentResolver;->getType(Landroid/net/Uri;)Ljava/lang/String;

    move-result-object v1

    :cond_3
    :goto_1
    if-eqz v1, :cond_5

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_4

    goto :goto_2

    :cond_4
    move v0, v8

    goto :goto_3

    :cond_5
    :goto_2
    move v0, v7

    :goto_3
    if-eqz v0, :cond_6

    goto :goto_4

    :cond_6
    const-string v0, "image/"

    invoke-static {v1, v0}, Ldn/n;->F0(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_7

    move v0, v6

    goto :goto_7

    :cond_7
    const-string v0, "video/"

    invoke-static {v1, v0}, Ldn/n;->F0(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_8

    move v0, v5

    goto :goto_7

    :cond_8
    invoke-static {v1, v2, v8}, Ldn/n;->h0(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v0

    if-nez v0, :cond_a

    const-string v0, "application/apk"

    invoke-static {v1, v0}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_9

    goto :goto_5

    :cond_9
    :goto_4
    move v0, v3

    goto :goto_7

    :cond_a
    :goto_5
    const/4 v0, 0x4

    goto :goto_7

    :sswitch_4
    const-string v0, "data"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_b

    goto :goto_6

    :cond_b
    const/16 v0, 0x8

    goto :goto_7

    :sswitch_5
    const-string v0, "android.resource"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_c

    goto :goto_6

    :cond_c
    move v0, v4

    goto :goto_7

    :cond_d
    :goto_6
    move v0, v7

    :goto_7
    invoke-static {v0}, Landroidx/appcompat/widget/b3;->g(I)I

    move-result v0

    if-eq v0, v6, :cond_11

    if-eq v0, v5, :cond_10

    if-eq v0, v3, :cond_f

    if-eq v0, v4, :cond_e

    new-instance v0, Lx9/d;

    invoke-direct {v0, v7}, Lx9/d;-><init>(I)V

    goto :goto_8

    :cond_e
    new-instance v0, Lx9/d;

    invoke-direct {v0, v8}, Lx9/d;-><init>(I)V

    goto :goto_8

    :cond_f
    new-instance v0, Landroidx/datastore/preferences/protobuf/g;

    invoke-direct {v0, v8}, Landroidx/datastore/preferences/protobuf/g;-><init>(I)V

    goto :goto_8

    :cond_10
    new-instance v0, Landroidx/datastore/preferences/protobuf/g;

    invoke-direct {v0, v7}, Landroidx/datastore/preferences/protobuf/g;-><init>(I)V

    goto :goto_8

    :cond_11
    new-instance v0, Lx9/d;

    invoke-direct {v0, v6}, Lx9/d;-><init>(I)V

    :goto_8
    iget-object p0, p0, Landroid/support/v4/media/n;->h:Ljava/lang/Object;

    check-cast p0, Landroid/net/Uri;

    invoke-interface {v0, p1, p0}, Lx9/c;->transformer(Landroid/content/Context;Landroid/net/Uri;)Landroid/graphics/drawable/BitmapDrawable;

    move-result-object p0

    return-object p0

    nop

    :sswitch_data_0
    .sparse-switch
        -0x15fbb353 -> :sswitch_5
        0x2eefaa -> :sswitch_4
        0x2ff57c -> :sswitch_3
        0x310888 -> :sswitch_2
        0x5f008eb -> :sswitch_1
        0x38b73479 -> :sswitch_0
    .end sparse-switch
.end method

.method public final e()Ljava/lang/Object;
    .locals 4

    :try_start_0
    sget-object v0, Lcom/google/gson/internal/v;->a:Lcom/google/gson/internal/v;

    iget-object v1, p0, Landroid/support/v4/media/n;->h:Ljava/lang/Object;

    check-cast v1, Ljava/lang/Class;

    invoke-virtual {v0, v1}, Lcom/google/gson/internal/v;->b(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    move-exception v0

    new-instance v1, Ljava/lang/RuntimeException;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Unable to create instance of "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p0, p0, Landroid/support/v4/media/n;->h:Ljava/lang/Object;

    check-cast p0, Ljava/lang/Class;

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p0, ". Registering an InstanceCreator or a TypeAdapter for this type, or adding a no-args constructor may fix this problem."

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v1, p0, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1
.end method

.method public final equals(Ljava/lang/Object;)Z
    .locals 4

    iget v0, p0, Landroid/support/v4/media/n;->e:I

    packed-switch v0, :pswitch_data_0

    invoke-super {p0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0

    :pswitch_0
    instance-of v0, p1, Lx0/d;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    goto :goto_4

    :cond_0
    check-cast p1, Lx0/d;

    iget-object v0, p1, Lx0/d;->a:Ljava/lang/Object;

    iget-object v2, p0, Landroid/support/v4/media/n;->h:Ljava/lang/Object;

    const/4 v3, 0x1

    if-eq v0, v2, :cond_2

    if-eqz v0, :cond_1

    invoke-virtual {v0, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    goto :goto_0

    :cond_1
    move v0, v1

    goto :goto_1

    :cond_2
    :goto_0
    move v0, v3

    :goto_1
    if-eqz v0, :cond_5

    iget-object p0, p0, Landroid/support/v4/media/n;->i:Ljava/lang/Object;

    iget-object p1, p1, Lx0/d;->b:Ljava/lang/Object;

    if-eq p1, p0, :cond_4

    if-eqz p1, :cond_3

    invoke-virtual {p1, p0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_3

    goto :goto_2

    :cond_3
    move p0, v1

    goto :goto_3

    :cond_4
    :goto_2
    move p0, v3

    :goto_3
    if-eqz p0, :cond_5

    move v1, v3

    :cond_5
    :goto_4
    return v1

    nop

    :pswitch_data_0
    .packed-switch 0xf
        :pswitch_0
    .end packed-switch
.end method

.method public final f(Landroid/view/View;Ly0/y1;)Ly0/y1;
    .locals 17

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    iget v3, v0, Landroid/support/v4/media/n;->e:I

    packed-switch v3, :pswitch_data_0

    goto/16 :goto_2

    :pswitch_0
    invoke-static/range {p1 .. p2}, Ly0/y0;->g(Landroid/view/View;Ly0/y1;)Ly0/y1;

    move-result-object v1

    iget-object v2, v1, Ly0/y1;->a:Ly0/w1;

    invoke-virtual {v2}, Ly0/w1;->j()Z

    move-result v2

    if-eqz v2, :cond_0

    goto/16 :goto_1

    :cond_0
    iget-object v2, v0, Landroid/support/v4/media/n;->h:Ljava/lang/Object;

    check-cast v2, Landroid/graphics/Rect;

    invoke-virtual {v1}, Ly0/y1;->b()I

    move-result v3

    iput v3, v2, Landroid/graphics/Rect;->left:I

    invoke-virtual {v1}, Ly0/y1;->d()I

    move-result v3

    iput v3, v2, Landroid/graphics/Rect;->top:I

    invoke-virtual {v1}, Ly0/y1;->c()I

    move-result v3

    iput v3, v2, Landroid/graphics/Rect;->right:I

    invoke-virtual {v1}, Ly0/y1;->a()I

    move-result v3

    iput v3, v2, Landroid/graphics/Rect;->bottom:I

    iget-object v3, v0, Landroid/support/v4/media/n;->i:Ljava/lang/Object;

    check-cast v3, Landroidx/viewpager/widget/ViewPager;

    invoke-virtual {v3}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v3

    const/4 v4, 0x0

    :goto_0
    if-ge v4, v3, :cond_1

    iget-object v5, v0, Landroid/support/v4/media/n;->i:Ljava/lang/Object;

    check-cast v5, Landroidx/viewpager/widget/ViewPager;

    invoke-virtual {v5, v4}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v5

    invoke-static {v5, v1}, Ly0/y0;->b(Landroid/view/View;Ly0/y1;)Ly0/y1;

    move-result-object v5

    invoke-virtual {v5}, Ly0/y1;->b()I

    move-result v6

    iget v7, v2, Landroid/graphics/Rect;->left:I

    invoke-static {v6, v7}, Ljava/lang/Math;->min(II)I

    move-result v6

    iput v6, v2, Landroid/graphics/Rect;->left:I

    invoke-virtual {v5}, Ly0/y1;->d()I

    move-result v6

    iget v7, v2, Landroid/graphics/Rect;->top:I

    invoke-static {v6, v7}, Ljava/lang/Math;->min(II)I

    move-result v6

    iput v6, v2, Landroid/graphics/Rect;->top:I

    invoke-virtual {v5}, Ly0/y1;->c()I

    move-result v6

    iget v7, v2, Landroid/graphics/Rect;->right:I

    invoke-static {v6, v7}, Ljava/lang/Math;->min(II)I

    move-result v6

    iput v6, v2, Landroid/graphics/Rect;->right:I

    invoke-virtual {v5}, Ly0/y1;->a()I

    move-result v5

    iget v6, v2, Landroid/graphics/Rect;->bottom:I

    invoke-static {v5, v6}, Ljava/lang/Math;->min(II)I

    move-result v5

    iput v5, v2, Landroid/graphics/Rect;->bottom:I

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_1
    new-instance v0, Ly0/p1;

    invoke-direct {v0, v1}, Ly0/p1;-><init>(Ly0/y1;)V

    iget v1, v2, Landroid/graphics/Rect;->left:I

    iget v3, v2, Landroid/graphics/Rect;->top:I

    iget v4, v2, Landroid/graphics/Rect;->right:I

    iget v2, v2, Landroid/graphics/Rect;->bottom:I

    invoke-static {v1, v3, v4, v2}, Lr0/c;->a(IIII)Lr0/c;

    move-result-object v1

    invoke-virtual {v0, v1}, Ly0/o1;->d(Lr0/c;)V

    invoke-virtual {v0}, Ly0/o1;->b()Ly0/y1;

    move-result-object v1

    :goto_1
    return-object v1

    :goto_2
    iget-object v3, v0, Landroid/support/v4/media/n;->h:Ljava/lang/Object;

    check-cast v3, Lf/w0;

    iget-object v0, v0, Landroid/support/v4/media/n;->i:Ljava/lang/Object;

    check-cast v0, Lr6/p;

    iget v5, v0, Lr6/p;->a:I

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v6, v2, Ly0/y1;->a:Ly0/w1;

    const/4 v7, 0x7

    invoke-virtual {v6, v7}, Ly0/w1;->f(I)Lr0/c;

    move-result-object v7

    const/16 v8, 0x20

    invoke-virtual {v6, v8}, Ly0/w1;->f(I)Lr0/c;

    move-result-object v6

    iget-object v8, v3, Lf/w0;->h:Ljava/lang/Object;

    check-cast v8, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;

    iget v9, v7, Lr0/c;->b:I

    iput v9, v8, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->v:I

    invoke-static/range {p1 .. p1}, Lk9/a;->Y(Landroid/view/View;)Z

    move-result v9

    invoke-virtual/range {p1 .. p1}, Landroid/view/View;->getPaddingBottom()I

    move-result v10

    invoke-virtual/range {p1 .. p1}, Landroid/view/View;->getPaddingLeft()I

    move-result v11

    invoke-virtual/range {p1 .. p1}, Landroid/view/View;->getPaddingRight()I

    move-result v12

    iget-boolean v13, v8, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->n:Z

    if-eqz v13, :cond_2

    invoke-virtual/range {p2 .. p2}, Ly0/y1;->a()I

    move-result v10

    iput v10, v8, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->u:I

    iget v14, v0, Lr6/p;->c:I

    add-int/2addr v10, v14

    :cond_2
    iget-boolean v14, v8, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->o:Z

    iget v0, v0, Lr6/p;->b:I

    iget v15, v7, Lr0/c;->a:I

    if-eqz v14, :cond_4

    if-eqz v9, :cond_3

    move v11, v0

    goto :goto_3

    :cond_3
    move v11, v5

    :goto_3
    add-int/2addr v11, v15

    :cond_4
    iget-boolean v14, v8, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->p:Z

    iget v4, v7, Lr0/c;->c:I

    if-eqz v14, :cond_6

    if-eqz v9, :cond_5

    goto :goto_4

    :cond_5
    move v5, v0

    :goto_4
    add-int v12, v5, v4

    :cond_6
    invoke-virtual/range {p1 .. p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup$MarginLayoutParams;

    iget-boolean v5, v8, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->r:Z

    const/4 v9, 0x1

    if-eqz v5, :cond_7

    iget v5, v0, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I

    if-eq v5, v15, :cond_7

    iput v15, v0, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I

    move/from16 v16, v9

    goto :goto_5

    :cond_7
    const/16 v16, 0x0

    :goto_5
    iget-boolean v5, v8, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->s:Z

    if-eqz v5, :cond_8

    iget v5, v0, Landroid/view/ViewGroup$MarginLayoutParams;->rightMargin:I

    if-eq v5, v4, :cond_8

    iput v4, v0, Landroid/view/ViewGroup$MarginLayoutParams;->rightMargin:I

    move/from16 v16, v9

    :cond_8
    iget-boolean v4, v8, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->t:Z

    if-eqz v4, :cond_9

    iget v4, v0, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I

    iget v5, v7, Lr0/c;->b:I

    if-eq v4, v5, :cond_9

    iput v5, v0, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I

    goto :goto_6

    :cond_9
    move/from16 v9, v16

    :goto_6
    if-eqz v9, :cond_a

    invoke-virtual {v1, v0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    :cond_a
    invoke-virtual/range {p1 .. p1}, Landroid/view/View;->getPaddingTop()I

    move-result v0

    invoke-virtual {v1, v11, v0, v12, v10}, Landroid/view/View;->setPadding(IIII)V

    iget-boolean v0, v3, Lf/w0;->e:Z

    if-eqz v0, :cond_b

    iget v1, v6, Lr0/c;->d:I

    iput v1, v8, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->l:I

    :cond_b
    if-nez v13, :cond_c

    if-eqz v0, :cond_d

    :cond_c
    invoke-virtual {v8}, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->K()V

    :cond_d
    return-object v2

    :pswitch_data_0
    .packed-switch 0xd
        :pswitch_0
    .end packed-switch
.end method

.method public final g()Ljava/io/InputStream;
    .locals 1

    iget-object p0, p0, Landroid/support/v4/media/n;->h:Ljava/lang/Object;

    check-cast p0, Ljava/net/HttpURLConnection;

    invoke-virtual {p0}, Ljava/net/URLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object p0

    const-string v0, "connection.inputStream"

    invoke-static {p0, v0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p0
.end method

.method public final h(Landroid/text/method/KeyListener;)Landroid/text/method/KeyListener;
    .locals 1

    instance-of v0, p1, Landroid/text/method/NumberKeyListener;

    xor-int/lit8 v0, v0, 0x1

    if-eqz v0, :cond_0

    iget-object p0, p0, Landroid/support/v4/media/n;->i:Ljava/lang/Object;

    check-cast p0, Ll1/b;

    iget-object p0, p0, Ll1/b;->c:Ljava/lang/Object;

    check-cast p0, Lw6/e;

    invoke-virtual {p0, p1}, Lw6/e;->d(Landroid/text/method/KeyListener;)Landroid/text/method/KeyListener;

    move-result-object p0

    return-object p0

    :cond_0
    return-object p1
.end method

.method public final hashCode()I
    .locals 2

    iget v0, p0, Landroid/support/v4/media/n;->e:I

    packed-switch v0, :pswitch_data_0

    invoke-super {p0}, Ljava/lang/Object;->hashCode()I

    move-result p0

    return p0

    :pswitch_0
    iget-object v0, p0, Landroid/support/v4/media/n;->h:Ljava/lang/Object;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    move v0, v1

    goto :goto_0

    :cond_0
    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    :goto_0
    iget-object p0, p0, Landroid/support/v4/media/n;->i:Ljava/lang/Object;

    if-nez p0, :cond_1

    goto :goto_1

    :cond_1
    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    move-result v1

    :goto_1
    xor-int p0, v0, v1

    return p0

    nop

    :pswitch_data_0
    .packed-switch 0xf
        :pswitch_0
    .end packed-switch
.end method

.method public final i()I
    .locals 8

    const/16 v0, -0x3e8

    const/4 v1, 0x0

    :try_start_0
    invoke-static {}, Lorg/xmlpull/v1/XmlPullParserFactory;->newInstance()Lorg/xmlpull/v1/XmlPullParserFactory;

    move-result-object v2

    invoke-virtual {v2}, Lorg/xmlpull/v1/XmlPullParserFactory;->newPullParser()Lorg/xmlpull/v1/XmlPullParser;

    move-result-object v2

    const-string v3, "factory.newPullParser()"

    invoke-static {v2, v3}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0}, Landroid/support/v4/media/n;->g()Ljava/io/InputStream;

    move-result-object v3
    :try_end_0
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_0 .. :try_end_0} :catch_4
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_3
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    :try_start_1
    invoke-interface {v2, v3, v1}, Lorg/xmlpull/v1/XmlPullParser;->setInput(Ljava/io/InputStream;Ljava/lang/String;)V

    invoke-interface {v2}, Lorg/xmlpull/v1/XmlPullParser;->getEventType()I

    move-result v4

    :goto_0
    const/4 v5, 0x2

    const/4 v6, 0x1

    if-eq v4, v6, :cond_8

    if-eq v4, v5, :cond_0

    goto/16 :goto_2

    :cond_0
    invoke-interface {v2}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v4

    if-eqz v4, :cond_6

    invoke-virtual {v4}, Ljava/lang/String;->hashCode()I

    move-result v5

    const/4 v6, 0x4

    sparse-switch v5, :sswitch_data_0

    goto/16 :goto_1

    :sswitch_0
    const-string v5, "versionName"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_1

    goto/16 :goto_1

    :cond_1
    invoke-interface {v2}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    move-result v4

    if-ne v4, v6, :cond_7

    iget-object v4, p0, Landroid/support/v4/media/n;->i:Ljava/lang/Object;

    check-cast v4, Ljava/lang/String;

    invoke-interface {v2}, Lorg/xmlpull/v1/XmlPullParser;->getText()Ljava/lang/String;

    move-result-object v5

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "versionName: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_2

    :sswitch_1
    const-string v5, "versionCode"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_2

    goto/16 :goto_1

    :cond_2
    invoke-interface {v2}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    move-result v4

    if-ne v4, v6, :cond_7

    iget-object v4, p0, Landroid/support/v4/media/n;->i:Ljava/lang/Object;

    check-cast v4, Ljava/lang/String;

    invoke-interface {v2}, Lorg/xmlpull/v1/XmlPullParser;->getText()Ljava/lang/String;

    move-result-object v5

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "versionCode: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_2

    :sswitch_2
    const-string v5, "appId"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_3

    goto/16 :goto_1

    :cond_3
    invoke-interface {v2}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    move-result v4

    if-ne v4, v6, :cond_7

    iget-object v4, p0, Landroid/support/v4/media/n;->i:Ljava/lang/Object;

    check-cast v4, Ljava/lang/String;

    invoke-interface {v2}, Lorg/xmlpull/v1/XmlPullParser;->getText()Ljava/lang/String;

    move-result-object v5

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "appId: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_2

    :sswitch_3
    const-string v5, "resultCode"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_4

    goto :goto_1

    :cond_4
    invoke-interface {v2}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    move-result v4

    if-ne v4, v6, :cond_7

    invoke-interface {v2}, Lorg/xmlpull/v1/XmlPullParser;->getText()Ljava/lang/String;

    move-result-object v1

    iget-object v4, p0, Landroid/support/v4/media/n;->i:Ljava/lang/Object;

    check-cast v4, Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "resultCode: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_2

    :sswitch_4
    const-string v5, "resultMsg"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_5

    goto :goto_1

    :cond_5
    invoke-interface {v2}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    move-result v4

    if-ne v4, v6, :cond_7

    iget-object v4, p0, Landroid/support/v4/media/n;->i:Ljava/lang/Object;

    check-cast v4, Ljava/lang/String;

    invoke-interface {v2}, Lorg/xmlpull/v1/XmlPullParser;->getText()Ljava/lang/String;

    move-result-object v5

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "resultMsg: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_2

    :cond_6
    :goto_1
    iget-object v4, p0, Landroid/support/v4/media/n;->i:Ljava/lang/Object;

    check-cast v4, Ljava/lang/String;

    const-string v5, "Unknown TAG"

    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_7
    :goto_2
    invoke-interface {v2}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    move-result v4

    goto/16 :goto_0

    :cond_8
    if-eqz v1, :cond_9

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1
    :try_end_1
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_1 .. :try_end_1} :catch_2
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_3

    :cond_9
    const/4 v1, -0x1

    :goto_3
    if-eqz v1, :cond_a

    if-eq v1, v6, :cond_a

    if-eq v1, v5, :cond_a

    const/16 v2, 0x3e8

    if-eq v1, v2, :cond_a

    goto :goto_4

    :cond_a
    move v0, v1

    :goto_4
    :try_start_2
    invoke-virtual {v3}, Ljava/io/InputStream;->close()V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_0

    goto :goto_9

    :catch_0
    move-exception v1

    iget-object p0, p0, Landroid/support/v4/media/n;->i:Ljava/lang/Object;

    check-cast p0, Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_9

    :catchall_0
    move-exception v0

    goto :goto_a

    :catch_1
    move-exception v1

    goto :goto_6

    :catch_2
    move-exception v1

    goto :goto_8

    :catchall_1
    move-exception v0

    goto :goto_b

    :catch_3
    move-exception v2

    goto :goto_5

    :catch_4
    move-exception v2

    goto :goto_7

    :goto_5
    move-object v3, v1

    move-object v1, v2

    :goto_6
    :try_start_3
    iget-object v2, p0, Landroid/support/v4/media/n;->i:Ljava/lang/Object;

    check-cast v2, Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    if-eqz v3, :cond_b

    :try_start_4
    invoke-virtual {v3}, Ljava/io/InputStream;->close()V
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_0

    goto :goto_9

    :goto_7
    move-object v3, v1

    move-object v1, v2

    :goto_8
    :try_start_5
    iget-object v2, p0, Landroid/support/v4/media/n;->i:Ljava/lang/Object;

    check-cast v2, Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    if-eqz v3, :cond_b

    :try_start_6
    invoke-virtual {v3}, Ljava/io/InputStream;->close()V
    :try_end_6
    .catch Ljava/io/IOException; {:try_start_6 .. :try_end_6} :catch_0

    :cond_b
    :goto_9
    return v0

    :goto_a
    move-object v1, v3

    :goto_b
    if-eqz v1, :cond_c

    :try_start_7
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V
    :try_end_7
    .catch Ljava/io/IOException; {:try_start_7 .. :try_end_7} :catch_5

    goto :goto_c

    :catch_5
    move-exception v1

    iget-object p0, p0, Landroid/support/v4/media/n;->i:Ljava/lang/Object;

    check-cast p0, Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_c
    :goto_c
    throw v0

    :sswitch_data_0
    .sparse-switch
        -0x6c7469dc -> :sswitch_4
        -0x221d6c56 -> :sswitch_3
        0x58b7f1c -> :sswitch_2
        0x290b12e5 -> :sswitch_1
        0x290fdf83 -> :sswitch_0
    .end sparse-switch
.end method

.method public final j(I)I
    .locals 5

    iget-object v0, p0, Landroid/support/v4/media/n;->h:Ljava/lang/Object;

    check-cast v0, [I

    const/4 v1, -0x1

    if-nez v0, :cond_0

    return v1

    :cond_0
    array-length v0, v0

    if-lt p1, v0, :cond_1

    return v1

    :cond_1
    iget-object v0, p0, Landroid/support/v4/media/n;->i:Ljava/lang/Object;

    move-object v2, v0

    check-cast v2, Ljava/util/List;

    if-nez v2, :cond_2

    goto :goto_4

    :cond_2
    check-cast v0, Ljava/util/List;

    const/4 v2, 0x0

    if-nez v0, :cond_3

    goto :goto_1

    :cond_3
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    add-int/2addr v0, v1

    :goto_0
    if-ltz v0, :cond_5

    iget-object v3, p0, Landroid/support/v4/media/n;->i:Ljava/lang/Object;

    check-cast v3, Ljava/util/List;

    invoke-interface {v3, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroidx/recyclerview/widget/c3;

    iget v4, v3, Landroidx/recyclerview/widget/c3;->e:I

    if-ne v4, p1, :cond_4

    move-object v2, v3

    goto :goto_1

    :cond_4
    add-int/lit8 v0, v0, -0x1

    goto :goto_0

    :cond_5
    :goto_1
    if-eqz v2, :cond_6

    iget-object v0, p0, Landroid/support/v4/media/n;->i:Ljava/lang/Object;

    check-cast v0, Ljava/util/List;

    invoke-interface {v0, v2}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    :cond_6
    iget-object v0, p0, Landroid/support/v4/media/n;->i:Ljava/lang/Object;

    check-cast v0, Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    const/4 v2, 0x0

    :goto_2
    if-ge v2, v0, :cond_8

    iget-object v3, p0, Landroid/support/v4/media/n;->i:Ljava/lang/Object;

    check-cast v3, Ljava/util/List;

    invoke-interface {v3, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroidx/recyclerview/widget/c3;

    iget v3, v3, Landroidx/recyclerview/widget/c3;->e:I

    if-lt v3, p1, :cond_7

    goto :goto_3

    :cond_7
    add-int/lit8 v2, v2, 0x1

    goto :goto_2

    :cond_8
    move v2, v1

    :goto_3
    if-eq v2, v1, :cond_9

    iget-object v0, p0, Landroid/support/v4/media/n;->i:Ljava/lang/Object;

    check-cast v0, Ljava/util/List;

    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroidx/recyclerview/widget/c3;

    iget-object v3, p0, Landroid/support/v4/media/n;->i:Ljava/lang/Object;

    check-cast v3, Ljava/util/List;

    invoke-interface {v3, v2}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    iget v0, v0, Landroidx/recyclerview/widget/c3;->e:I

    goto :goto_5

    :cond_9
    :goto_4
    move v0, v1

    :goto_5
    if-ne v0, v1, :cond_a

    iget-object v0, p0, Landroid/support/v4/media/n;->h:Ljava/lang/Object;

    check-cast v0, [I

    array-length v2, v0

    invoke-static {v0, p1, v2, v1}, Ljava/util/Arrays;->fill([IIII)V

    iget-object p0, p0, Landroid/support/v4/media/n;->h:Ljava/lang/Object;

    check-cast p0, [I

    array-length p0, p0

    return p0

    :cond_a
    add-int/lit8 v0, v0, 0x1

    iget-object v2, p0, Landroid/support/v4/media/n;->h:Ljava/lang/Object;

    check-cast v2, [I

    array-length v2, v2

    invoke-static {v0, v2}, Ljava/lang/Math;->min(II)I

    move-result v0

    iget-object p0, p0, Landroid/support/v4/media/n;->h:Ljava/lang/Object;

    check-cast p0, [I

    invoke-static {p0, p1, v0, v1}, Ljava/util/Arrays;->fill([IIII)V

    return v0
.end method

.method public final k(Landroid/view/View;)Z
    .locals 5

    iget-object v0, p0, Landroid/support/v4/media/n;->i:Ljava/lang/Object;

    check-cast v0, Landroidx/recyclerview/widget/f3;

    iget-object v1, p0, Landroid/support/v4/media/n;->h:Ljava/lang/Object;

    check-cast v1, Landroidx/recyclerview/widget/g3;

    check-cast v1, Landroidx/recyclerview/widget/v1;

    iget v2, v1, Landroidx/recyclerview/widget/v1;->a:I

    iget-object v1, v1, Landroidx/recyclerview/widget/v1;->b:Landroidx/recyclerview/widget/x1;

    packed-switch v2, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    invoke-virtual {v1}, Landroidx/recyclerview/widget/x1;->H()I

    move-result v1

    goto :goto_1

    :goto_0
    invoke-virtual {v1}, Landroidx/recyclerview/widget/x1;->J()I

    move-result v1

    :goto_1
    iget-object v2, p0, Landroid/support/v4/media/n;->h:Ljava/lang/Object;

    check-cast v2, Landroidx/recyclerview/widget/g3;

    check-cast v2, Landroidx/recyclerview/widget/v1;

    invoke-virtual {v2}, Landroidx/recyclerview/widget/v1;->c()I

    move-result v2

    iget-object v3, p0, Landroid/support/v4/media/n;->h:Ljava/lang/Object;

    check-cast v3, Landroidx/recyclerview/widget/g3;

    check-cast v3, Landroidx/recyclerview/widget/v1;

    invoke-virtual {v3, p1}, Landroidx/recyclerview/widget/v1;->b(Landroid/view/View;)I

    move-result v3

    iget-object v4, p0, Landroid/support/v4/media/n;->h:Ljava/lang/Object;

    check-cast v4, Landroidx/recyclerview/widget/g3;

    check-cast v4, Landroidx/recyclerview/widget/v1;

    invoke-virtual {v4, p1}, Landroidx/recyclerview/widget/v1;->a(Landroid/view/View;)I

    move-result p1

    iput v1, v0, Landroidx/recyclerview/widget/f3;->b:I

    iput v2, v0, Landroidx/recyclerview/widget/f3;->c:I

    iput v3, v0, Landroidx/recyclerview/widget/f3;->d:I

    iput p1, v0, Landroidx/recyclerview/widget/f3;->e:I

    iget-object p0, p0, Landroid/support/v4/media/n;->i:Ljava/lang/Object;

    move-object p1, p0

    check-cast p1, Landroidx/recyclerview/widget/f3;

    const/16 v0, 0x6003

    or-int/lit8 v0, v0, 0x0

    iput v0, p1, Landroidx/recyclerview/widget/f3;->a:I

    check-cast p0, Landroidx/recyclerview/widget/f3;

    invoke-virtual {p0}, Landroidx/recyclerview/widget/f3;->a()Z

    move-result p0

    return p0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final l(Landroid/util/AttributeSet;I)V
    .locals 3

    iget-object v0, p0, Landroid/support/v4/media/n;->h:Ljava/lang/Object;

    check-cast v0, Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    sget-object v1, Ld/a;->i:[I

    const/4 v2, 0x0

    invoke-virtual {v0, p1, v1, p2, v2}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[III)Landroid/content/res/TypedArray;

    move-result-object p1

    const/16 p2, 0xe

    :try_start_0
    invoke-virtual {p1, p2}, Landroid/content/res/TypedArray;->hasValue(I)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    invoke-virtual {p1, p2, v1}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_0
    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    iget-object p0, p0, Landroid/support/v4/media/n;->i:Ljava/lang/Object;

    check-cast p0, Ll1/b;

    iget-object p0, p0, Ll1/b;->c:Ljava/lang/Object;

    check-cast p0, Lw6/e;

    invoke-virtual {p0, v1}, Lw6/e;->n(Z)V

    return-void

    :catchall_0
    move-exception p0

    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    throw p0
.end method

.method public final n(II)V
    .locals 3

    iget-object v0, p0, Landroid/support/v4/media/n;->h:Ljava/lang/Object;

    check-cast v0, [I

    if-eqz v0, :cond_3

    array-length v0, v0

    if-lt p1, v0, :cond_0

    goto :goto_2

    :cond_0
    add-int v0, p1, p2

    invoke-virtual {p0, v0}, Landroid/support/v4/media/n;->b(I)V

    iget-object v1, p0, Landroid/support/v4/media/n;->h:Ljava/lang/Object;

    check-cast v1, [I

    array-length v2, v1

    sub-int/2addr v2, p1

    sub-int/2addr v2, p2

    invoke-static {v1, p1, v1, v0, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iget-object v1, p0, Landroid/support/v4/media/n;->h:Ljava/lang/Object;

    check-cast v1, [I

    const/4 v2, -0x1

    invoke-static {v1, p1, v0, v2}, Ljava/util/Arrays;->fill([IIII)V

    iget-object v0, p0, Landroid/support/v4/media/n;->i:Ljava/lang/Object;

    check-cast v0, Ljava/util/List;

    if-nez v0, :cond_1

    goto :goto_2

    :cond_1
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    add-int/2addr v0, v2

    :goto_0
    if-ltz v0, :cond_3

    iget-object v1, p0, Landroid/support/v4/media/n;->i:Ljava/lang/Object;

    check-cast v1, Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroidx/recyclerview/widget/c3;

    iget v2, v1, Landroidx/recyclerview/widget/c3;->e:I

    if-ge v2, p1, :cond_2

    goto :goto_1

    :cond_2
    add-int/2addr v2, p2

    iput v2, v1, Landroidx/recyclerview/widget/c3;->e:I

    :goto_1
    add-int/lit8 v0, v0, -0x1

    goto :goto_0

    :cond_3
    :goto_2
    return-void
.end method

.method public final o(II)V
    .locals 5

    iget-object v0, p0, Landroid/support/v4/media/n;->h:Ljava/lang/Object;

    check-cast v0, [I

    if-eqz v0, :cond_4

    array-length v0, v0

    if-lt p1, v0, :cond_0

    goto :goto_2

    :cond_0
    add-int v0, p1, p2

    invoke-virtual {p0, v0}, Landroid/support/v4/media/n;->b(I)V

    iget-object v1, p0, Landroid/support/v4/media/n;->h:Ljava/lang/Object;

    check-cast v1, [I

    array-length v2, v1

    sub-int/2addr v2, p1

    sub-int/2addr v2, p2

    invoke-static {v1, v0, v1, p1, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iget-object v1, p0, Landroid/support/v4/media/n;->h:Ljava/lang/Object;

    check-cast v1, [I

    array-length v2, v1

    sub-int/2addr v2, p2

    array-length v3, v1

    const/4 v4, -0x1

    invoke-static {v1, v2, v3, v4}, Ljava/util/Arrays;->fill([IIII)V

    iget-object v1, p0, Landroid/support/v4/media/n;->i:Ljava/lang/Object;

    check-cast v1, Ljava/util/List;

    if-nez v1, :cond_1

    goto :goto_2

    :cond_1
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    add-int/2addr v1, v4

    :goto_0
    if-ltz v1, :cond_4

    iget-object v2, p0, Landroid/support/v4/media/n;->i:Ljava/lang/Object;

    check-cast v2, Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroidx/recyclerview/widget/c3;

    iget v3, v2, Landroidx/recyclerview/widget/c3;->e:I

    if-ge v3, p1, :cond_2

    goto :goto_1

    :cond_2
    if-ge v3, v0, :cond_3

    iget-object v2, p0, Landroid/support/v4/media/n;->i:Ljava/lang/Object;

    check-cast v2, Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    goto :goto_1

    :cond_3
    sub-int/2addr v3, p2

    iput v3, v2, Landroidx/recyclerview/widget/c3;->e:I

    :goto_1
    add-int/lit8 v1, v1, -0x1

    goto :goto_0

    :cond_4
    :goto_2
    return-void
.end method

.method public final onCancel()V
    .locals 0

    iget-object p0, p0, Landroid/support/v4/media/n;->h:Ljava/lang/Object;

    check-cast p0, Lr3/r;

    invoke-virtual {p0}, Lr3/r;->d()V

    return-void
.end method

.method public final p(Landroid/view/inputmethod/InputConnection;Landroid/view/inputmethod/EditorInfo;)Landroid/view/inputmethod/InputConnection;
    .locals 0

    iget-object p0, p0, Landroid/support/v4/media/n;->i:Ljava/lang/Object;

    check-cast p0, Ll1/b;

    if-nez p1, :cond_0

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/4 p0, 0x0

    goto :goto_0

    :cond_0
    iget-object p0, p0, Ll1/b;->c:Ljava/lang/Object;

    check-cast p0, Lw6/e;

    invoke-virtual {p0, p1, p2}, Lw6/e;->i(Landroid/view/inputmethod/InputConnection;Landroid/view/inputmethod/EditorInfo;)Landroid/view/inputmethod/InputConnection;

    move-result-object p0

    :goto_0
    return-object p0
.end method

.method public final q(Lv0/f;)V
    .locals 4

    iget v0, p1, Lv0/f;->b:I

    const/4 v1, 0x1

    if-nez v0, :cond_0

    move v2, v1

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    :goto_0
    if-eqz v2, :cond_1

    iget-object v0, p0, Landroid/support/v4/media/n;->h:Ljava/lang/Object;

    check-cast v0, Lf/u0;

    iget-object v2, p0, Landroid/support/v4/media/n;->i:Ljava/lang/Object;

    check-cast v2, Landroid/os/Handler;

    new-instance v3, Landroid/support/v4/media/i;

    iget-object p1, p1, Lv0/f;->a:Landroid/graphics/Typeface;

    invoke-direct {v3, p0, v0, v1, p1}, Landroid/support/v4/media/i;-><init>(Ljava/lang/Object;Ljava/lang/Object;ILjava/lang/Object;)V

    invoke-virtual {v2, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_1

    :cond_1
    iget-object p1, p0, Landroid/support/v4/media/n;->h:Ljava/lang/Object;

    check-cast p1, Lf/u0;

    iget-object v1, p0, Landroid/support/v4/media/n;->i:Ljava/lang/Object;

    check-cast v1, Landroid/os/Handler;

    new-instance v2, La/b;

    const/4 v3, 0x4

    invoke-direct {v2, p0, p1, v0, v3}, La/b;-><init>(Ljava/lang/Object;Ljava/lang/Object;II)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :goto_1
    return-void
.end method

.method public final r(Ljava/lang/String;Landroid/os/Binder;Landroid/os/Messenger;)V
    .locals 2

    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    const-string v1, "data_media_item_id"

    invoke-virtual {v0, v1, p1}, Landroid/os/BaseBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    const-string p1, "data_callback_token"

    invoke-static {v0, p1, p2}, Ln0/k;->b(Landroid/os/Bundle;Ljava/lang/String;Landroid/os/IBinder;)V

    const/4 p1, 0x4

    invoke-virtual {p0, p1, v0, p3}, Landroid/support/v4/media/n;->s(ILandroid/os/Bundle;Landroid/os/Messenger;)V

    return-void
.end method

.method public final s(ILandroid/os/Bundle;Landroid/os/Messenger;)V
    .locals 1

    invoke-static {}, Landroid/os/Message;->obtain()Landroid/os/Message;

    move-result-object v0

    iput p1, v0, Landroid/os/Message;->what:I

    const/4 p1, 0x1

    iput p1, v0, Landroid/os/Message;->arg1:I

    invoke-virtual {v0, p2}, Landroid/os/Message;->setData(Landroid/os/Bundle;)V

    iput-object p3, v0, Landroid/os/Message;->replyTo:Landroid/os/Messenger;

    iget-object p0, p0, Landroid/support/v4/media/n;->h:Ljava/lang/Object;

    check-cast p0, Landroid/os/Messenger;

    invoke-virtual {p0, v0}, Landroid/os/Messenger;->send(Landroid/os/Message;)V

    return-void
.end method

.method public final t(IIII)V
    .locals 2

    iget-object v0, p0, Landroid/support/v4/media/n;->i:Ljava/lang/Object;

    check-cast v0, Landroidx/cardview/widget/CardView;

    iget-object v0, v0, Landroidx/cardview/widget/CardView;->j:Landroid/graphics/Rect;

    invoke-virtual {v0, p1, p2, p3, p4}, Landroid/graphics/Rect;->set(IIII)V

    iget-object p0, p0, Landroid/support/v4/media/n;->i:Ljava/lang/Object;

    move-object v0, p0

    check-cast v0, Landroidx/cardview/widget/CardView;

    move-object v1, p0

    check-cast v1, Landroidx/cardview/widget/CardView;

    iget-object v1, v1, Landroidx/cardview/widget/CardView;->i:Landroid/graphics/Rect;

    iget v1, v1, Landroid/graphics/Rect;->left:I

    add-int/2addr p1, v1

    move-object v1, p0

    check-cast v1, Landroidx/cardview/widget/CardView;

    iget-object v1, v1, Landroidx/cardview/widget/CardView;->i:Landroid/graphics/Rect;

    iget v1, v1, Landroid/graphics/Rect;->top:I

    add-int/2addr p2, v1

    move-object v1, p0

    check-cast v1, Landroidx/cardview/widget/CardView;

    iget-object v1, v1, Landroidx/cardview/widget/CardView;->i:Landroid/graphics/Rect;

    iget v1, v1, Landroid/graphics/Rect;->right:I

    add-int/2addr p3, v1

    check-cast p0, Landroidx/cardview/widget/CardView;

    iget-object p0, p0, Landroidx/cardview/widget/CardView;->i:Landroid/graphics/Rect;

    iget p0, p0, Landroid/graphics/Rect;->bottom:I

    add-int/2addr p4, p0

    invoke-static {v0, p1, p2, p3, p4}, Landroidx/cardview/widget/CardView;->a(Landroidx/cardview/widget/CardView;IIII)V

    return-void
.end method

.method public final toString()Ljava/lang/String;
    .locals 2

    iget v0, p0, Landroid/support/v4/media/n;->e:I

    packed-switch v0, :pswitch_data_0

    invoke-super {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :pswitch_0
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Pair{"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Landroid/support/v4/media/n;->h:Ljava/lang/Object;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, " "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Landroid/support/v4/media/n;->i:Ljava/lang/Object;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p0, "}"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :pswitch_data_0
    .packed-switch 0xf
        :pswitch_0
    .end packed-switch
.end method
