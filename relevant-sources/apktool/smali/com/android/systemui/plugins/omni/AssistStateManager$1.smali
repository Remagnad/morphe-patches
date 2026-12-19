.class Lcom/android/systemui/plugins/omni/AssistStateManager$1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/app/appsearch/observer/ObserverCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/systemui/plugins/omni/AssistStateManager;-><init>(Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/systemui/plugins/omni/AssistStateManager;

.field final synthetic val$context:Landroid/content/Context;


# direct methods
.method public constructor <init>(Lcom/android/systemui/plugins/omni/AssistStateManager;Landroid/content/Context;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lcom/android/systemui/plugins/omni/AssistStateManager$1;->this$0:Lcom/android/systemui/plugins/omni/AssistStateManager;

    iput-object p2, p0, Lcom/android/systemui/plugins/omni/AssistStateManager$1;->val$context:Landroid/content/Context;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onDocumentChanged(Landroid/app/appsearch/observer/DocumentChangeInfo;)V
    .locals 2

    const-string v0, "AssistStateManager"

    const-string v1, "onDocumentChanged"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    invoke-virtual {p1}, Landroid/app/appsearch/observer/DocumentChangeInfo;->getChangedDocumentIds()Ljava/util/Set;

    move-result-object p1

    const-string v0, "entry_point"

    invoke-interface {p1, v0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/android/systemui/plugins/omni/AssistStateManager$1;->this$0:Lcom/android/systemui/plugins/omni/AssistStateManager;

    iget-object p0, p0, Lcom/android/systemui/plugins/omni/AssistStateManager$1;->val$context:Landroid/content/Context;

    invoke-static {p1, p0}, Lcom/android/systemui/plugins/omni/AssistStateManager;->j(Lcom/android/systemui/plugins/omni/AssistStateManager;Landroid/content/Context;)V

    :cond_0
    return-void
.end method

.method public onSchemaChanged(Landroid/app/appsearch/observer/SchemaChangeInfo;)V
    .locals 0

    return-void
.end method
