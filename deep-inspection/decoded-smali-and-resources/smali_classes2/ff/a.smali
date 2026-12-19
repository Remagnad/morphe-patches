.class public final Lff/a;
.super Lff/b;
.source "SourceFile"


# instance fields
.field public final A:I

.field public final B:I

.field public final C:I

.field public final D:I

.field public final E:I

.field public final F:I

.field public final G:I

.field public final H:I

.field public final I:I

.field public final J:I

.field public final K:I

.field public final synthetic e:I

.field public final f:I

.field public final g:I

.field public final h:I

.field public final i:I

.field public final j:I

.field public final k:I

.field public final l:I

.field public final m:I

.field public final n:I

.field public final o:I

.field public final p:I

.field public final q:I

.field public final r:I

.field public final s:I

.field public final t:I

.field public final u:I

.field public final v:I

.field public final w:I

.field public final x:I

.field public final y:I

.field public final z:I


# direct methods
.method public constructor <init>(ILandroid/content/Context;II)V
    .locals 16

    move-object/from16 v0, p0

    move/from16 v1, p1

    move-object/from16 v2, p2

    move/from16 v3, p3

    move/from16 v4, p4

    iput v4, v0, Lff/a;->e:I

    const/4 v5, 0x1

    const v11, 0x7f090015

    const v12, 0x7f090013

    const v13, 0x7f0701da

    const v14, 0x7f0900b2

    const v15, 0x7f0900b7

    const v6, 0x7f0900b6

    const v7, 0x7f0900eb

    const v8, 0x7f090158

    const v9, 0x7f090012

    const-string v10, "context"

    if-eq v4, v5, :cond_1

    const/4 v5, 0x2

    if-eq v4, v5, :cond_0

    invoke-static {v2, v10}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {v0, v2, v1, v3}, Lff/b;-><init>(Landroid/content/Context;II)V

    const v2, 0x7f090156

    invoke-virtual {v0, v2, v3}, Lff/b;->a(II)I

    move-result v2

    iput v2, v0, Lff/a;->f:I

    invoke-virtual {v0, v8, v3}, Lff/b;->a(II)I

    move-result v2

    iput v2, v0, Lff/a;->g:I

    const v2, 0x7f0900e0

    invoke-virtual {v0, v2, v3}, Lff/b;->a(II)I

    move-result v2

    iput v2, v0, Lff/a;->i:I

    const v2, 0x7f0900e3

    invoke-virtual {v0, v2, v1}, Lff/b;->a(II)I

    move-result v2

    iput v2, v0, Lff/a;->j:I

    const v2, 0x7f0900e6

    invoke-virtual {v0, v2, v1}, Lff/b;->a(II)I

    move-result v2

    iput v2, v0, Lff/a;->k:I

    const v2, 0x7f0900dd

    invoke-virtual {v0, v2, v1}, Lff/b;->a(II)I

    move-result v2

    iput v2, v0, Lff/a;->l:I

    invoke-virtual {v0, v7, v1}, Lff/b;->a(II)I

    move-result v2

    iput v2, v0, Lff/a;->m:I

    invoke-virtual {v0, v6, v3}, Lff/b;->a(II)I

    move-result v2

    iput v2, v0, Lff/a;->n:I

    invoke-virtual {v0, v6, v3}, Lff/b;->a(II)I

    move-result v2

    iput v2, v0, Lff/a;->o:I

    invoke-virtual {v0, v15, v1}, Lff/b;->a(II)I

    move-result v2

    iput v2, v0, Lff/a;->p:I

    invoke-virtual {v0, v14, v1}, Lff/b;->a(II)I

    move-result v2

    iput v2, v0, Lff/a;->q:I

    invoke-virtual {v0, v13}, Lff/b;->b(I)I

    move-result v2

    iput v2, v0, Lff/a;->r:I

    const v2, 0x7f09014f

    invoke-virtual {v0, v2, v1}, Lff/b;->a(II)I

    move-result v2

    iput v2, v0, Lff/a;->s:I

    const v2, 0x7f090152

    invoke-virtual {v0, v2, v3}, Lff/b;->a(II)I

    move-result v2

    iput v2, v0, Lff/a;->t:I

    invoke-virtual {v0, v12, v3}, Lff/b;->a(II)I

    move-result v2

    iput v2, v0, Lff/a;->u:I

    invoke-virtual {v0, v11, v1}, Lff/b;->a(II)I

    move-result v2

    iput v2, v0, Lff/a;->v:I

    invoke-virtual {v0, v9, v3}, Lff/b;->a(II)I

    move-result v2

    iput v2, v0, Lff/a;->w:I

    const v2, 0x7f090010

    invoke-virtual {v0, v2, v1}, Lff/b;->a(II)I

    move-result v2

    iput v2, v0, Lff/a;->x:I

    const v2, 0x7f090319

    invoke-virtual {v0, v2, v3}, Lff/b;->a(II)I

    const v2, 0x7f090314

    invoke-virtual {v0, v2, v1}, Lff/b;->a(II)I

    move-result v2

    iput v2, v0, Lff/a;->A:I

    const v2, 0x7f090315

    invoke-virtual {v0, v2, v1}, Lff/b;->a(II)I

    move-result v2

    iput v2, v0, Lff/a;->B:I

    const v2, 0x7f090317

    invoke-virtual {v0, v2, v1}, Lff/b;->a(II)I

    move-result v2

    iput v2, v0, Lff/a;->C:I

    const v2, 0x7f0900e8

    invoke-virtual {v0, v2, v1}, Lff/b;->a(II)I

    move-result v2

    iput v2, v0, Lff/a;->D:I

    const v2, 0x7f070089

    invoke-virtual {v0, v2}, Lff/b;->b(I)I

    const v2, 0x7f0901f2

    invoke-virtual {v0, v2, v1}, Lff/b;->a(II)I

    move-result v1

    iput v1, v0, Lff/a;->G:I

    const v1, 0x7f090206

    invoke-virtual {v0, v1, v3}, Lff/b;->a(II)I

    move-result v1

    iput v1, v0, Lff/a;->H:I

    const v1, 0x7f090133

    invoke-virtual {v0, v1, v3}, Lff/b;->a(II)I

    move-result v1

    iput v1, v0, Lff/a;->I:I

    const v1, 0x7f090205

    invoke-virtual {v0, v1, v3}, Lff/b;->a(II)I

    move-result v1

    iput v1, v0, Lff/a;->J:I

    const v1, 0x7f0901a6

    invoke-virtual {v0, v1, v3}, Lff/b;->a(II)I

    move-result v1

    iput v1, v0, Lff/a;->K:I

    return-void

    :cond_0
    invoke-static {v2, v10}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {v0, v2, v1, v3}, Lff/b;-><init>(Landroid/content/Context;II)V

    const v2, 0x7f090157

    invoke-virtual {v0, v2, v3}, Lff/b;->a(II)I

    move-result v2

    iput v2, v0, Lff/a;->f:I

    const v2, 0x7f090159

    invoke-virtual {v0, v2, v3}, Lff/b;->a(II)I

    move-result v2

    iput v2, v0, Lff/a;->g:I

    const v2, 0x7f090154

    invoke-virtual {v0, v2, v3}, Lff/b;->a(II)I

    move-result v2

    iput v2, v0, Lff/a;->h:I

    const v2, 0x7f0900e1

    invoke-virtual {v0, v2, v3}, Lff/b;->a(II)I

    move-result v2

    iput v2, v0, Lff/a;->i:I

    const v2, 0x7f0900e4

    invoke-virtual {v0, v2, v1}, Lff/b;->a(II)I

    move-result v2

    iput v2, v0, Lff/a;->j:I

    const v2, 0x7f0900e7

    invoke-virtual {v0, v2, v1}, Lff/b;->a(II)I

    move-result v2

    iput v2, v0, Lff/a;->k:I

    const v2, 0x7f0900de

    invoke-virtual {v0, v2, v1}, Lff/b;->a(II)I

    move-result v2

    iput v2, v0, Lff/a;->l:I

    const v2, 0x7f0900ec

    invoke-virtual {v0, v2, v1}, Lff/b;->a(II)I

    move-result v2

    iput v2, v0, Lff/a;->m:I

    const v2, 0x7f0900b5

    invoke-virtual {v0, v2, v3}, Lff/b;->a(II)I

    move-result v2

    iput v2, v0, Lff/a;->n:I

    const v2, 0x7f0900b4

    invoke-virtual {v0, v2, v3}, Lff/b;->a(II)I

    move-result v2

    iput v2, v0, Lff/a;->o:I

    const v2, 0x7f0900b8

    invoke-virtual {v0, v2, v1}, Lff/b;->a(II)I

    move-result v2

    iput v2, v0, Lff/a;->p:I

    const v2, 0x7f0900b3

    invoke-virtual {v0, v2, v1}, Lff/b;->a(II)I

    move-result v2

    iput v2, v0, Lff/a;->q:I

    const v2, 0x7f0701db

    invoke-virtual {v0, v2}, Lff/b;->b(I)I

    move-result v2

    iput v2, v0, Lff/a;->r:I

    const v2, 0x7f090150

    invoke-virtual {v0, v2, v1}, Lff/b;->a(II)I

    move-result v2

    iput v2, v0, Lff/a;->s:I

    const v2, 0x7f090153

    invoke-virtual {v0, v2, v3}, Lff/b;->a(II)I

    move-result v2

    iput v2, v0, Lff/a;->t:I

    const v2, 0x7f090014

    invoke-virtual {v0, v2, v3}, Lff/b;->a(II)I

    move-result v2

    iput v2, v0, Lff/a;->u:I

    const v2, 0x7f090016

    invoke-virtual {v0, v2, v1}, Lff/b;->a(II)I

    move-result v2

    iput v2, v0, Lff/a;->v:I

    invoke-virtual {v0, v9, v3}, Lff/b;->a(II)I

    move-result v2

    iput v2, v0, Lff/a;->w:I

    const v2, 0x7f090011

    invoke-virtual {v0, v2, v1}, Lff/b;->a(II)I

    move-result v2

    iput v2, v0, Lff/a;->x:I

    const v2, 0x7f0900ea

    invoke-virtual {v0, v2, v1}, Lff/b;->a(II)I

    move-result v2

    iput v2, v0, Lff/a;->y:I

    const v2, 0x7f090312

    invoke-virtual {v0, v2, v1}, Lff/b;->a(II)I

    move-result v2

    iput v2, v0, Lff/a;->z:I

    const v2, 0x7f090319

    invoke-virtual {v0, v2, v3}, Lff/b;->a(II)I

    const v2, 0x7f090316

    invoke-virtual {v0, v2, v1}, Lff/b;->a(II)I

    move-result v2

    iput v2, v0, Lff/a;->B:I

    const v2, 0x7f090318

    invoke-virtual {v0, v2, v1}, Lff/b;->a(II)I

    move-result v2

    iput v2, v0, Lff/a;->C:I

    const v2, 0x7f0900e9

    invoke-virtual {v0, v2, v1}, Lff/b;->a(II)I

    move-result v2

    iput v2, v0, Lff/a;->D:I

    const v2, 0x7f090311

    invoke-virtual {v0, v2, v1}, Lff/b;->a(II)I

    move-result v2

    iput v2, v0, Lff/a;->E:I

    const v2, 0x7f090313

    invoke-virtual {v0, v2, v1}, Lff/b;->a(II)I

    move-result v2

    iput v2, v0, Lff/a;->F:I

    const v2, 0x7f070089

    invoke-virtual {v0, v2}, Lff/b;->b(I)I

    const v2, 0x7f0901f4

    invoke-virtual {v0, v2, v1}, Lff/b;->a(II)I

    move-result v1

    iput v1, v0, Lff/a;->G:I

    const v1, 0x7f09020b

    invoke-virtual {v0, v1, v3}, Lff/b;->a(II)I

    move-result v1

    iput v1, v0, Lff/a;->H:I

    const v1, 0x7f090136

    invoke-virtual {v0, v1, v3}, Lff/b;->a(II)I

    move-result v1

    iput v1, v0, Lff/a;->I:I

    const v1, 0x7f090209

    invoke-virtual {v0, v1, v3}, Lff/b;->a(II)I

    move-result v1

    iput v1, v0, Lff/a;->J:I

    const v1, 0x7f0901aa

    invoke-virtual {v0, v1, v3}, Lff/b;->a(II)I

    move-result v1

    iput v1, v0, Lff/a;->K:I

    return-void

    :cond_1
    invoke-static {v2, v10}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {v0, v2, v1, v3}, Lff/b;-><init>(Landroid/content/Context;II)V

    const v2, 0x7f090155

    invoke-virtual {v0, v2, v3}, Lff/b;->a(II)I

    move-result v2

    iput v2, v0, Lff/a;->f:I

    invoke-virtual {v0, v8, v3}, Lff/b;->a(II)I

    move-result v2

    iput v2, v0, Lff/a;->g:I

    const v2, 0x7f0900df

    invoke-virtual {v0, v2, v3}, Lff/b;->a(II)I

    move-result v2

    iput v2, v0, Lff/a;->i:I

    const v2, 0x7f0900e2

    invoke-virtual {v0, v2, v1}, Lff/b;->a(II)I

    move-result v2

    iput v2, v0, Lff/a;->j:I

    const v2, 0x7f0900e5

    invoke-virtual {v0, v2, v1}, Lff/b;->a(II)I

    move-result v2

    iput v2, v0, Lff/a;->k:I

    const v2, 0x7f0900dc

    invoke-virtual {v0, v2, v1}, Lff/b;->a(II)I

    move-result v2

    iput v2, v0, Lff/a;->l:I

    invoke-virtual {v0, v7, v1}, Lff/b;->a(II)I

    move-result v2

    iput v2, v0, Lff/a;->m:I

    invoke-virtual {v0, v6, v3}, Lff/b;->a(II)I

    move-result v2

    iput v2, v0, Lff/a;->n:I

    invoke-virtual {v0, v6, v3}, Lff/b;->a(II)I

    move-result v2

    iput v2, v0, Lff/a;->o:I

    invoke-virtual {v0, v15, v1}, Lff/b;->a(II)I

    move-result v2

    iput v2, v0, Lff/a;->p:I

    invoke-virtual {v0, v14, v1}, Lff/b;->a(II)I

    move-result v2

    iput v2, v0, Lff/a;->q:I

    invoke-virtual {v0, v13}, Lff/b;->b(I)I

    move-result v2

    iput v2, v0, Lff/a;->r:I

    const v2, 0x7f09014e

    invoke-virtual {v0, v2, v1}, Lff/b;->a(II)I

    move-result v2

    iput v2, v0, Lff/a;->s:I

    const v2, 0x7f090151

    invoke-virtual {v0, v2, v3}, Lff/b;->a(II)I

    move-result v2

    iput v2, v0, Lff/a;->t:I

    invoke-virtual {v0, v12, v3}, Lff/b;->a(II)I

    move-result v2

    iput v2, v0, Lff/a;->u:I

    invoke-virtual {v0, v11, v1}, Lff/b;->a(II)I

    move-result v2

    iput v2, v0, Lff/a;->v:I

    invoke-virtual {v0, v9, v3}, Lff/b;->a(II)I

    move-result v2

    iput v2, v0, Lff/a;->w:I

    const v2, 0x7f090010

    invoke-virtual {v0, v2, v1}, Lff/b;->a(II)I

    move-result v2

    iput v2, v0, Lff/a;->x:I

    const v2, 0x7f090319

    invoke-virtual {v0, v2, v3}, Lff/b;->a(II)I

    const v2, 0x7f090314

    invoke-virtual {v0, v2, v1}, Lff/b;->a(II)I

    move-result v2

    iput v2, v0, Lff/a;->A:I

    const v2, 0x7f090315

    invoke-virtual {v0, v2, v1}, Lff/b;->a(II)I

    move-result v2

    iput v2, v0, Lff/a;->B:I

    const v2, 0x7f090317

    invoke-virtual {v0, v2, v1}, Lff/b;->a(II)I

    move-result v2

    iput v2, v0, Lff/a;->C:I

    const v2, 0x7f0900e8

    invoke-virtual {v0, v2, v1}, Lff/b;->a(II)I

    move-result v2

    iput v2, v0, Lff/a;->D:I

    const v2, 0x7f070089

    invoke-virtual {v0, v2}, Lff/b;->b(I)I

    const v2, 0x7f0901f0

    invoke-virtual {v0, v2, v1}, Lff/b;->a(II)I

    move-result v1

    iput v1, v0, Lff/a;->G:I

    const v1, 0x7f090203

    invoke-virtual {v0, v1, v3}, Lff/b;->a(II)I

    move-result v1

    iput v1, v0, Lff/a;->H:I

    const v1, 0x7f090132

    invoke-virtual {v0, v1, v3}, Lff/b;->a(II)I

    move-result v1

    iput v1, v0, Lff/a;->I:I

    const v1, 0x7f090208

    invoke-virtual {v0, v1, v3}, Lff/b;->a(II)I

    move-result v1

    iput v1, v0, Lff/a;->J:I

    const v1, 0x7f0901a9

    invoke-virtual {v0, v1, v3}, Lff/b;->a(II)I

    move-result v1

    iput v1, v0, Lff/a;->K:I

    return-void
.end method
