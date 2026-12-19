.class public final Lyi/f;
.super Lkotlin/jvm/internal/k;
.source "SourceFile"

# interfaces
.implements Lum/a;


# instance fields
.field public final synthetic e:Lyi/i;

.field public final synthetic h:Landroid/content/Context;


# direct methods
.method public constructor <init>(Lyi/i;Landroid/content/Context;)V
    .locals 0

    iput-object p1, p0, Lyi/f;->e:Lyi/i;

    iput-object p2, p0, Lyi/f;->h:Landroid/content/Context;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/k;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .locals 5

    iget-object v0, p0, Lyi/f;->e:Lyi/i;

    invoke-virtual {v0}, Lyi/i;->H()Lcom/samsung/app/honeyspace/edge/appsedge/ui/folder/viewmodel/AppsEdgeFolderViewModel;

    move-result-object v1

    iget-object v1, v1, Lhb/i0;->H:Lcb/h;

    if-eqz v1, :cond_0

    iget-object v1, v1, Lcb/h;->i:Lcom/honeyspace/ui/common/model/FolderType;

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    sget-object v2, Lcom/honeyspace/ui/common/model/FolderType$PopupType;->INSTANCE:Lcom/honeyspace/ui/common/model/FolderType$PopupType;

    invoke-static {v1, v2}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    iget-object p0, p0, Lyi/f;->h:Landroid/content/Context;

    if-eqz v1, :cond_1

    new-instance v1, Lzi/d;

    invoke-virtual {v0}, Lyi/i;->H()Lcom/samsung/app/honeyspace/edge/appsedge/ui/folder/viewmodel/AppsEdgeFolderViewModel;

    move-result-object v2

    iget-boolean v2, v2, Lcom/samsung/app/honeyspace/edge/appsedge/ui/folder/viewmodel/AppsEdgeFolderViewModel;->f1:Z

    invoke-direct {v1, p0, v2}, Lzi/d;-><init>(Landroid/content/Context;Z)V

    new-instance p0, Lyi/d;

    const/4 v2, 0x0

    invoke-direct {p0, v0, v2}, Lyi/d;-><init>(Lyi/i;I)V

    iput-object p0, v1, Lzi/a;->i:Lyi/m;

    new-instance p0, Landroidx/picker/features/composable/widget/b;

    const/16 v2, 0xb

    invoke-direct {p0, v2, v0}, Landroidx/picker/features/composable/widget/b;-><init>(ILjava/lang/Object;)V

    iput-object p0, v1, Lzi/a;->j:Landroid/view/View$OnTouchListener;

    new-instance p0, Lyi/e;

    invoke-direct {p0, v0}, Lyi/e;-><init>(Lyi/i;)V

    iput-object p0, v1, Lzi/d;->o:Lum/a;

    goto :goto_1

    :cond_1
    new-instance v1, Lzi/b;

    invoke-virtual {v0}, Lyi/i;->H()Lcom/samsung/app/honeyspace/edge/appsedge/ui/folder/viewmodel/AppsEdgeFolderViewModel;

    move-result-object v2

    iget-boolean v2, v2, Lcom/samsung/app/honeyspace/edge/appsedge/ui/folder/viewmodel/AppsEdgeFolderViewModel;->f1:Z

    iget-object v3, v0, Lyi/i;->v:Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

    iget-object v4, v0, Lyi/i;->x:Lgi/m;

    invoke-direct {v1, p0, v2, v3, v4}, Lzi/b;-><init>(Landroid/content/Context;ZLcom/honeyspace/sdk/source/GlobalSettingsDataSource;Lgi/m;)V

    new-instance p0, Lyi/d;

    const/4 v2, 0x1

    invoke-direct {p0, v0, v2}, Lyi/d;-><init>(Lyi/i;I)V

    iput-object p0, v1, Lzi/a;->i:Lyi/m;

    :goto_1
    return-object v1
.end method
