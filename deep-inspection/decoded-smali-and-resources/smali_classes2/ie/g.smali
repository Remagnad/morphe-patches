.class public final synthetic Lie/g;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic e:Ljava/lang/String;

.field public final synthetic h:I


# direct methods
.method public synthetic constructor <init>(Ljava/lang/String;I)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lie/g;->e:Ljava/lang/String;

    iput p2, p0, Lie/g;->h:I

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .locals 1

    iget-object v0, p0, Lie/g;->e:Ljava/lang/String;

    iget p0, p0, Lie/g;->h:I

    invoke-static {p1, p0, v0}, Lhi/a;->a(Landroid/view/View;ILjava/lang/String;)V

    return-void
.end method
