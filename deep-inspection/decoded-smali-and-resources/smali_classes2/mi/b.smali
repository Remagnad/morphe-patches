.class public final Lmi/b;
.super Lcom/honeyspace/common/reflection/AbstractBaseReflection;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/common/log/LogTag;


# instance fields
.field public final synthetic e:I

.field public final h:Ljava/lang/String;


# direct methods
.method public constructor <init>(I)V
    .locals 1

    iput p1, p0, Lmi/b;->e:I

    const/4 v0, 0x1

    if-eq p1, v0, :cond_4

    const/4 v0, 0x2

    if-eq p1, v0, :cond_3

    const/4 v0, 0x3

    if-eq p1, v0, :cond_2

    const/4 v0, 0x4

    if-eq p1, v0, :cond_1

    const/4 v0, 0x5

    if-eq p1, v0, :cond_0

    invoke-direct {p0}, Lcom/honeyspace/common/reflection/AbstractBaseReflection;-><init>()V

    const-string p1, "AppsEdge.ContextReflection"

    iput-object p1, p0, Lmi/b;->h:Ljava/lang/String;

    return-void

    :cond_0
    invoke-direct {p0}, Lcom/honeyspace/common/reflection/AbstractBaseReflection;-><init>()V

    const-string p1, "AppsEdge.SemWindowManagerReflection"

    iput-object p1, p0, Lmi/b;->h:Ljava/lang/String;

    return-void

    :cond_1
    invoke-direct {p0}, Lcom/honeyspace/common/reflection/AbstractBaseReflection;-><init>()V

    const-string p1, "AppsEdge.PendingIntentReflection"

    iput-object p1, p0, Lmi/b;->h:Ljava/lang/String;

    return-void

    :cond_2
    invoke-direct {p0}, Lcom/honeyspace/common/reflection/AbstractBaseReflection;-><init>()V

    const-string p1, "AppsEdge.LayoutParamsReflection"

    iput-object p1, p0, Lmi/b;->h:Ljava/lang/String;

    return-void

    :cond_3
    invoke-direct {p0}, Lcom/honeyspace/common/reflection/AbstractBaseReflection;-><init>()V

    const-string p1, "AppsEdge.IntentReflection"

    iput-object p1, p0, Lmi/b;->h:Ljava/lang/String;

    return-void

    :cond_4
    invoke-direct {p0}, Lcom/honeyspace/common/reflection/AbstractBaseReflection;-><init>()V

    const-string p1, "AppsEdge.DragAndDropHelperReflection"

    iput-object p1, p0, Lmi/b;->h:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final a(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    const-string v0, "getDisplay"

    invoke-virtual {p0, p1, v0}, Lcom/honeyspace/common/reflection/AbstractBaseReflection;->invokeNormalMethod(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    if-eqz p0, :cond_0

    check-cast p0, Landroid/view/Display;

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return-object p0
.end method

.method public final b(Ljava/lang/Object;IILandroid/graphics/Rect;III)Landroid/graphics/Bitmap;
    .locals 12

    const/16 v0, 0x9

    new-array v1, v0, [Ljava/lang/Class;

    sget-object v2, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    const/4 v3, 0x0

    aput-object v2, v1, v3

    const/4 v4, 0x1

    aput-object v2, v1, v4

    sget-object v5, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    const/4 v6, 0x2

    aput-object v5, v1, v6

    const/4 v7, 0x3

    const-class v8, Landroid/graphics/Rect;

    aput-object v8, v1, v7

    const/4 v8, 0x4

    aput-object v2, v1, v8

    const/4 v9, 0x5

    aput-object v2, v1, v9

    const/4 v10, 0x6

    aput-object v5, v1, v10

    const/4 v11, 0x7

    aput-object v2, v1, v11

    const/16 v2, 0x8

    aput-object v5, v1, v2

    new-array v0, v0, [Ljava/lang/Object;

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    aput-object v5, v0, v3

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v0, v4

    sget-object v3, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    aput-object v3, v0, v6

    aput-object p4, v0, v7

    invoke-static/range {p5 .. p5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v0, v8

    invoke-static/range {p6 .. p6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v0, v9

    sget-object v4, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    aput-object v4, v0, v10

    invoke-static/range {p7 .. p7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v0, v11

    aput-object v3, v0, v2

    const-string v2, "screenshot"

    move-object v3, p0

    move-object v4, p1

    invoke-virtual {p0, p1, v2, v1, v0}, Lcom/honeyspace/common/reflection/AbstractBaseReflection;->invokeNormalMethod(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    const-string v1, "null cannot be cast to non-null type android.graphics.Bitmap"

    invoke-static {v0, v1}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Landroid/graphics/Bitmap;

    return-object v0
.end method

.method public final getBaseClassName()Ljava/lang/String;
    .locals 0

    iget p0, p0, Lmi/b;->e:I

    packed-switch p0, :pswitch_data_0

    const-string p0, "com.samsung.android.view.SemWindowManager"

    return-object p0

    :pswitch_0
    const-string p0, "android.app.PendingIntent"

    return-object p0

    :pswitch_1
    const-string p0, "android.view.WindowManager.LayoutParams"

    return-object p0

    :pswitch_2
    const-string p0, "android.content.Intent"

    return-object p0

    :pswitch_3
    const-string p0, "com.samsung.android.multiwindow.DragAndDropHelper"

    return-object p0

    :pswitch_4
    const-string p0, "android.content.Context"

    return-object p0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public final getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lmi/b;->h:Ljava/lang/String;

    return-object p0
.end method
