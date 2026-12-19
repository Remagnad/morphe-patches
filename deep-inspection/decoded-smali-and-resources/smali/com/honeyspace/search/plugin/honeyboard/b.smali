.class public final synthetic Lcom/honeyspace/search/plugin/honeyboard/b;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic e:Lcom/honeyspace/search/plugin/honeyboard/MelonPluginHoneyBoard;

.field public final synthetic h:Landroid/content/Context;

.field public final synthetic i:Landroid/view/View;

.field public final synthetic j:Ljava/lang/String;

.field public final synthetic k:Z

.field public final synthetic l:Lcom/samsung/android/honeyboard/plugins/board/PluginSearchCallback;


# direct methods
.method public synthetic constructor <init>(Lcom/honeyspace/search/plugin/honeyboard/MelonPluginHoneyBoard;Landroid/content/Context;Landroid/view/View;Ljava/lang/String;ZLcom/samsung/android/honeyboard/plugins/board/PluginSearchCallback;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/search/plugin/honeyboard/b;->e:Lcom/honeyspace/search/plugin/honeyboard/MelonPluginHoneyBoard;

    iput-object p2, p0, Lcom/honeyspace/search/plugin/honeyboard/b;->h:Landroid/content/Context;

    iput-object p3, p0, Lcom/honeyspace/search/plugin/honeyboard/b;->i:Landroid/view/View;

    iput-object p4, p0, Lcom/honeyspace/search/plugin/honeyboard/b;->j:Ljava/lang/String;

    iput-boolean p5, p0, Lcom/honeyspace/search/plugin/honeyboard/b;->k:Z

    iput-object p6, p0, Lcom/honeyspace/search/plugin/honeyboard/b;->l:Lcom/samsung/android/honeyboard/plugins/board/PluginSearchCallback;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .locals 7

    iget-object v0, p0, Lcom/honeyspace/search/plugin/honeyboard/b;->e:Lcom/honeyspace/search/plugin/honeyboard/MelonPluginHoneyBoard;

    iget-object v1, p0, Lcom/honeyspace/search/plugin/honeyboard/b;->h:Landroid/content/Context;

    iget-object v2, p0, Lcom/honeyspace/search/plugin/honeyboard/b;->i:Landroid/view/View;

    iget-object v3, p0, Lcom/honeyspace/search/plugin/honeyboard/b;->j:Ljava/lang/String;

    iget-boolean v4, p0, Lcom/honeyspace/search/plugin/honeyboard/b;->k:Z

    iget-object v5, p0, Lcom/honeyspace/search/plugin/honeyboard/b;->l:Lcom/samsung/android/honeyboard/plugins/board/PluginSearchCallback;

    move-object v6, p1

    invoke-static/range {v0 .. v6}, Lcom/honeyspace/search/plugin/honeyboard/MelonPluginHoneyBoard;->a(Lcom/honeyspace/search/plugin/honeyboard/MelonPluginHoneyBoard;Landroid/content/Context;Landroid/view/View;Ljava/lang/String;ZLcom/samsung/android/honeyboard/plugins/board/PluginSearchCallback;Landroid/view/View;)V

    return-void
.end method
