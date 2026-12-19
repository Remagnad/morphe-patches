.class public abstract Loa/e;
.super Landroidx/databinding/ViewDataBinding;
.source "SourceFile"


# static fields
.field public static final synthetic j:I


# instance fields
.field public final e:Lcom/honeyspace/ui/honeypots/appscreen/presentation/AppscreenContainerView;

.field public final h:Loa/u;

.field public i:Lcom/honeyspace/ui/honeypots/appscreen/viewmodel/AppscreenViewModel;


# direct methods
.method public constructor <init>(Ljava/lang/Object;Landroid/view/View;Lcom/honeyspace/ui/honeypots/appscreen/presentation/AppscreenContainerView;Loa/u;)V
    .locals 1

    const/16 v0, 0xa

    invoke-direct {p0, p1, p2, v0}, Landroidx/databinding/ViewDataBinding;-><init>(Ljava/lang/Object;Landroid/view/View;I)V

    iput-object p3, p0, Loa/e;->e:Lcom/honeyspace/ui/honeypots/appscreen/presentation/AppscreenContainerView;

    iput-object p4, p0, Loa/e;->h:Loa/u;

    return-void
.end method


# virtual methods
.method public abstract c(Lcom/honeyspace/ui/honeypots/appscreen/viewmodel/AppscreenViewModel;)V
.end method
