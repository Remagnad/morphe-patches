.class public abstract Lec/a;
.super Landroidx/databinding/ViewDataBinding;
.source "SourceFile"


# instance fields
.field public final e:Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatContainer;

.field public final h:Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;

.field public i:Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;


# direct methods
.method public constructor <init>(Ljava/lang/Object;Landroid/view/View;Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatContainer;Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;)V
    .locals 1

    const/16 v0, 0x8

    invoke-direct {p0, p1, p2, v0}, Landroidx/databinding/ViewDataBinding;-><init>(Ljava/lang/Object;Landroid/view/View;I)V

    iput-object p3, p0, Lec/a;->e:Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatContainer;

    iput-object p4, p0, Lec/a;->h:Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;

    return-void
.end method


# virtual methods
.method public abstract c(Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;)V
.end method
