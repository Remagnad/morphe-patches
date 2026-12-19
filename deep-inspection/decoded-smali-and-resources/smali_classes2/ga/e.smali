.class public abstract Lga/e;
.super Landroidx/databinding/ViewDataBinding;
.source "SourceFile"


# instance fields
.field public final e:Lcom/google/android/material/tabs/TabLayout;

.field public h:Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;


# direct methods
.method public constructor <init>(Ljava/lang/Object;Landroid/view/View;Lcom/google/android/material/tabs/TabLayout;)V
    .locals 1

    const/4 v0, 0x1

    invoke-direct {p0, p1, p2, v0}, Landroidx/databinding/ViewDataBinding;-><init>(Ljava/lang/Object;Landroid/view/View;I)V

    iput-object p3, p0, Lga/e;->e:Lcom/google/android/material/tabs/TabLayout;

    return-void
.end method


# virtual methods
.method public abstract c(Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;)V
.end method
