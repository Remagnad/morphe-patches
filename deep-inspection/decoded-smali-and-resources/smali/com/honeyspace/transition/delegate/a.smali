.class public final synthetic Lcom/honeyspace/transition/delegate/a;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic e:I

.field public final synthetic h:Ljava/lang/Object;

.field public final synthetic i:Ljava/lang/Object;

.field public final synthetic j:J

.field public final synthetic k:J


# direct methods
.method public synthetic constructor <init>(Landroid/animation/AnimatorSet;Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;JJ)V
    .locals 1

    .line 1
    const/4 v0, 0x0

    iput v0, p0, Lcom/honeyspace/transition/delegate/a;->e:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/transition/delegate/a;->i:Ljava/lang/Object;

    iput-object p2, p0, Lcom/honeyspace/transition/delegate/a;->h:Ljava/lang/Object;

    iput-wide p3, p0, Lcom/honeyspace/transition/delegate/a;->j:J

    iput-wide p5, p0, Lcom/honeyspace/transition/delegate/a;->k:J

    return-void
.end method

.method public synthetic constructor <init>(Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;Landroid/animation/AnimatorSet;JJ)V
    .locals 1

    .line 2
    const/4 v0, 0x1

    iput v0, p0, Lcom/honeyspace/transition/delegate/a;->e:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/transition/delegate/a;->h:Ljava/lang/Object;

    iput-object p2, p0, Lcom/honeyspace/transition/delegate/a;->i:Ljava/lang/Object;

    iput-wide p3, p0, Lcom/honeyspace/transition/delegate/a;->j:J

    iput-wide p5, p0, Lcom/honeyspace/transition/delegate/a;->k:J

    return-void
.end method

.method public synthetic constructor <init>(Lcom/samsung/android/rubin/sdk/module/generalcollection/RunestoneCollectionProvider;JJLjava/lang/String;)V
    .locals 1

    .line 3
    const/4 v0, 0x2

    iput v0, p0, Lcom/honeyspace/transition/delegate/a;->e:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/transition/delegate/a;->i:Ljava/lang/Object;

    iput-wide p2, p0, Lcom/honeyspace/transition/delegate/a;->j:J

    iput-wide p4, p0, Lcom/honeyspace/transition/delegate/a;->k:J

    iput-object p6, p0, Lcom/honeyspace/transition/delegate/a;->h:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 15

    iget v0, p0, Lcom/honeyspace/transition/delegate/a;->e:I

    iget-object v1, p0, Lcom/honeyspace/transition/delegate/a;->h:Ljava/lang/Object;

    iget-object v2, p0, Lcom/honeyspace/transition/delegate/a;->i:Ljava/lang/Object;

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    move-object v4, v1

    check-cast v4, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;

    move-object v3, v2

    check-cast v3, Landroid/animation/AnimatorSet;

    iget-wide v5, p0, Lcom/honeyspace/transition/delegate/a;->j:J

    iget-wide v7, p0, Lcom/honeyspace/transition/delegate/a;->k:J

    invoke-static/range {v3 .. v8}, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;->a(Landroid/animation/AnimatorSet;Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;JJ)V

    return-void

    :pswitch_1
    move-object v9, v2

    check-cast v9, Landroid/animation/AnimatorSet;

    move-object v10, v1

    check-cast v10, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;

    iget-wide v11, p0, Lcom/honeyspace/transition/delegate/a;->j:J

    iget-wide v13, p0, Lcom/honeyspace/transition/delegate/a;->k:J

    invoke-static/range {v9 .. v14}, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;->b(Landroid/animation/AnimatorSet;Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;JJ)V

    return-void

    :goto_0
    move-object v0, v2

    check-cast v0, Lcom/samsung/android/rubin/sdk/module/generalcollection/RunestoneCollectionProvider;

    iget-wide v2, p0, Lcom/honeyspace/transition/delegate/a;->j:J

    iget-wide v4, p0, Lcom/honeyspace/transition/delegate/a;->k:J

    move-object p0, v1

    check-cast p0, Ljava/lang/String;

    move-wide v1, v2

    move-wide v3, v4

    move-object v5, p0

    invoke-static/range {v0 .. v5}, Lcom/samsung/android/rubin/sdk/module/generalcollection/RunestoneCollectionProvider;->a(Lcom/samsung/android/rubin/sdk/module/generalcollection/RunestoneCollectionProvider;JJLjava/lang/String;)V

    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
