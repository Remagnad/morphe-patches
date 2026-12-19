.class public abstract Lrb/e;
.super Landroidx/databinding/ViewDataBinding;
.source "SourceFile"


# instance fields
.field public final e:Lcom/honeyspace/ui/honeypots/homescreen/pageedit/PageEditPanel;

.field public h:Lcom/honeyspace/ui/honeypots/homescreen/viewmodel/HomescreenViewModel;

.field public i:Lwb/d;


# direct methods
.method public constructor <init>(Ljava/lang/Object;Landroid/view/View;Lcom/honeyspace/ui/honeypots/homescreen/pageedit/PageEditPanel;)V
    .locals 1

    const/4 v0, 0x6

    invoke-direct {p0, p1, p2, v0}, Landroidx/databinding/ViewDataBinding;-><init>(Ljava/lang/Object;Landroid/view/View;I)V

    iput-object p3, p0, Lrb/e;->e:Lcom/honeyspace/ui/honeypots/homescreen/pageedit/PageEditPanel;

    return-void
.end method


# virtual methods
.method public abstract c(Lcom/honeyspace/ui/honeypots/homescreen/viewmodel/HomescreenViewModel;)V
.end method
