.class public final synthetic Lcom/honeyspace/gesture/recentsanimation/c;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic e:Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;

.field public final synthetic h:Landroid/view/View;


# direct methods
.method public synthetic constructor <init>(Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/gesture/recentsanimation/c;->e:Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;

    iput-object p2, p0, Lcom/honeyspace/gesture/recentsanimation/c;->h:Landroid/view/View;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 1

    iget-object v0, p0, Lcom/honeyspace/gesture/recentsanimation/c;->e:Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;

    iget-object p0, p0, Lcom/honeyspace/gesture/recentsanimation/c;->h:Landroid/view/View;

    invoke-static {v0, p0}, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->p(Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;Landroid/view/View;)V

    return-void
.end method
