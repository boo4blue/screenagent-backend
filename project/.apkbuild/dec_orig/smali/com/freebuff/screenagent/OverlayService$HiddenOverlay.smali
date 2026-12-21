.class Lcom/freebuff/screenagent/OverlayService$HiddenOverlay;
.super Ljava/lang/Object;
.source "OverlayService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/freebuff/screenagent/OverlayService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "HiddenOverlay"
.end annotation


# instance fields
.field final flags:I

.field final lp:Landroid/view/WindowManager$LayoutParams;

.field final view:Landroid/view/View;


# direct methods
.method constructor <init>(Landroid/view/View;Landroid/view/WindowManager$LayoutParams;I)V
    .locals 0

    .line 152
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 153
    iput-object p1, p0, Lcom/freebuff/screenagent/OverlayService$HiddenOverlay;->view:Landroid/view/View;

    .line 154
    iput-object p2, p0, Lcom/freebuff/screenagent/OverlayService$HiddenOverlay;->lp:Landroid/view/WindowManager$LayoutParams;

    .line 155
    iput p3, p0, Lcom/freebuff/screenagent/OverlayService$HiddenOverlay;->flags:I

    .line 156
    return-void
.end method
