.class public final synthetic Lcom/honeyspace/transition/floating/a;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic e:Lcom/honeyspace/transition/floating/FloatingIconView;

.field public final synthetic h:Z

.field public final synthetic i:Landroid/view/ViewGroup;


# direct methods
.method public synthetic constructor <init>(Lcom/honeyspace/transition/floating/FloatingIconView;ZLandroid/view/ViewGroup;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/transition/floating/a;->e:Lcom/honeyspace/transition/floating/FloatingIconView;

    iput-boolean p2, p0, Lcom/honeyspace/transition/floating/a;->h:Z

    iput-object p3, p0, Lcom/honeyspace/transition/floating/a;->i:Landroid/view/ViewGroup;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    iget-boolean v0, p0, Lcom/honeyspace/transition/floating/a;->h:Z

    iget-object v1, p0, Lcom/honeyspace/transition/floating/a;->i:Landroid/view/ViewGroup;

    iget-object p0, p0, Lcom/honeyspace/transition/floating/a;->e:Lcom/honeyspace/transition/floating/FloatingIconView;

    invoke-static {p0, v0, v1}, Lcom/honeyspace/transition/floating/FloatingIconView$Companion;->a(Lcom/honeyspace/transition/floating/FloatingIconView;ZLandroid/view/ViewGroup;)V

    return-void
.end method
