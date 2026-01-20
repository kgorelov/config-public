import XMonad
import XMonad.ManageHook

import XMonad.Config.Gnome
import XMonad.Config.Desktop

import XMonad.Util.EZConfig
import XMonad.Actions.CycleWS

import XMonad.Actions.RotSlaves
import XMonad.Actions.UpdatePointer

import XMonad.Hooks.ManageDocks

import XMonad.Layout.PerWorkspace
import XMonad.Layout.Named
import XMonad.Layout.ResizableTile
import XMonad.Layout.IM
import XMonad.Layout.Tabbed
import XMonad.Layout.TwoPane
import XMonad.Layout.Grid
import XMonad.Layout.ResizeScreen
import XMonad.Layout.NoBorders

import XMonad.Hooks.ManageHelpers

import Data.Ratio ((%))

import XMonad.Hooks.EwmhDesktops
import XMonad.Hooks.SetWMName

import qualified XMonad.StackSet as W
-- import qualified Data.Map        as M

wsEdit   = "1:edit"
wsIM     = "5:im"
wsMail   = "6:mail"
wsInet   = "7:inet"
wsMusic   = "7:music"

--terminalCmd   = "uxterm -font 'Terminus-20' -bg black -fg cyan -cr cyan"
--terminalCmd   = "gnome-terminal"
--terminalCmd   = "uxterm -fa 'Monospace:size=12' -bg '#10281a' -fg '#cccccc' -cr '#cccccc'"
terminalCmd   = "uxterm -font 'Terminus-20' -bg black -fg orange -cr orange"
--terminalCmd   = "uxterm -bg white -fg black -cr black"
scratchpadCmd = "gnome-terminal --disable-factory --name scratchpad --window-with-profile=scratchpad"
--scratchpadCmd = "uxterm --window-with-profile=scratchpad"
browserCmd    = "firefox"
dmenuRunCmd   = "dmenu_run -b"
doCmd         = "dmenu_run -b"

-- Send a switch command to the indicator-keyboard-service via D-Bus
kbdLayoutSwitchCmd = "gdbus call --session --dest com.canonical.indicator.keyboard --object-path /com/canonical/indicator/keyboard --method org.gtk.Actions.Activate next [] {}"


main = xmonad $ gnomeConfig
       {
         workspaces         = [wsEdit] ++ (map show [2..4]) ++ [wsIM] ++ [wsMail] ++ [wsInet] ++ [wsMusic]
       , terminal           = terminalCmd
       --, modMask            = mod4Mask -- Super
       , modMask            = mod1Mask -- Meta
       -- , manageHook         = manageHook gnomeConfig <+> manageDocks <+> scratchpadManageHook (W.RationalRect 0.025 0.1 0.45 0.8) <+> myManageHook
       , manageHook         = manageHook gnomeConfig <+> manageDocks <+> myManageHook
       , layoutHook         = smartBorders $ desktopLayoutModifiers $ myLayouts
       -- , logHook            = myLogHook >> logHook gnomeConfig
       , focusFollowsMouse  = True
       , borderWidth        = 1
       , normalBorderColor  = "#000000"
       , focusedBorderColor = "#660000"
       , startupHook = startupHook gnomeConfig >> setWMName "LG3D" -- this should trick stupid java programs
       }
       `additionalKeysP` myKeys
       `removeKeysP` myRemovedKeys

-- myLogHook = do
--   updatePointer (Relative 0.4 0.4)

-- myKeys = \conf -> mkKeymap conf $
myKeys =
-- myKeys conf@(XConfig {XMonad.modMask = modm}) = M.fromList $
         [ ("M-<F1>",     windows W.swapMaster)
         , ("M-S-<F1>",   windows W.focusMaster)
         , ("M-\\",       spawn dmenuRunCmd)
         , ("M-<Escape>", kill)
         , ("M-<F5>",     sendMessage Shrink)
         , ("M-<F6>",     windows W.focusUp)
         , ("M-<F7>",     windows W.focusDown)
         , ("M-S-<F6>",   windows W.swapUp)
         , ("M-S-<F7>",   windows W.swapDown)
         , ("M-<F8>",     sendMessage Expand)
         , ("M-<F9>",     sendMessage (IncMasterN (1)))
         , ("M-S-<F9>",   sendMessage (IncMasterN (-1)))
         , ("M-<F10>",    restart "xmonad" True)
         , ("M-C-<Left>", prevWS)
         , ("M-C-<Right>",nextWS)
         , ("M-C-l",      spawn "gnome-screensaver-command -l")
         -- launch scrot to print whole screen by Prt Sc
         -- , ((0,  0xff61), spawn "scrot -e 'mv $f ~/Pictures/ScreenShots/ 2>/dev/null'")
         -- launch scrot to print screen area by Alt+Prt Sc
         -- , ((mod1Mask, 0xff61), spawn "scrot -s -e 'mv $f ~/Pictures/ScreenShots/ 2>/dev/null'")
         -- , ("M-<0xff61>", spawn "scrot -s -e 'mv $f ~/Pictures/ScreenShots/ 2>/dev/null'")
         , ("M-<F12>", spawn "scrot -s -e 'mv $f ~/Pictures/ScreenShots/ 2>/dev/null'")
         -- Terminal
         , ("C-`",        spawn terminalCmd)
         -- , ("C-`",        spawn "uxterm -font 'Terminus-20' -bg black -fg orange -cr orange")
         -- , ("C-`",        spawn "uxterm -bg white -fg black -cr black") -- white terminal, fixed (default)
         -- , ("C-`",        spawn "uxterm -bg white -fg black -cr black -fa 'Monospace:size=11'") -- white terminal, monospace
         -- , ("C-`",        spawn "uxterm -bg gray -fg black -cr black")
         -- , ("M-`",        spawn "uxterm -font 'Terminus-20' -bg black -fg cyan -cr cyan")
         -- , ("M-`",        spawn "uxterm")
         , ("M-`",        spawn terminalCmd)
         , ("M-<F11>",        sendMessage ToggleStruts)
         , ("M-C-<Tab>",  rotSlavesUp)
         , ("M-C-S-<Tab>",rotSlavesDown)
         , ("M-<Home>",      prevScreen)
         , ("M-<End>",       nextScreen)
         , ("M-S-<Home>",    shiftPrevScreen)
         , ("M-S-<End>",     shiftNextScreen)
         , ("M-<Insert>",    windows W.swapMaster)
         , ("M-S-<Insert>",  windows W.focusMaster)
         , ("M-<Page_Up>",   windows W.focusUp)
         , ("M-<Page_Down>", windows W.focusDown)
         , ("M-S-<Page_Up>", windows W.swapUp)
         , ("M-S-<Page_Down>", windows W.swapDown)
--         , ("M-S-\\", spawn kbdLayoutSwitchCmd) -- works, ugly though
        , ("C-\\", spawn kbdLayoutSwitchCmd) -- Switch layout the Emacs way :)
--        , (<Caps_Lock>, spawn kbdLayoutSwitchCmd) -- Switch layout the Emacs way :)
         -- , ("M-<Left>",   sendMessage Shrink)
         -- , ("M-<Right>",  sendMessage Expand)
         --, ("M-C-c",      windows W.focusedBorderColor = "#000000")
         -- , ("M-pause", restart "xmonad" True) -- does not work
         , ("M-C-<Del>", spawn "gnome-session-quit --power-off")
         ]

myRemovedKeys = [ "M-S-c", "M-h", "M-j", "M-k", "M-l", "M-n", "M-p"
                , "M-b", "M-,", "M-.", "M-/", "M-S-/"
                , "M-<Return>", "M-S-<Return>"
                , "M-e", "M-w", "M-S-e", "M-S-w"
                , "M-q", "M-S-q"
                ]

-- myLayouts = onWorkspace wsIM im $
--            (tiled ||| twoPane ||| full)
--    where
--      tiled = named "Tiled" $ ResizableTall 1 (3/100) (1/2) []
--      full = named "Full" Full
--      tabbed = named "Tabbed" simpleTabbedAlways
--      twoPane = named "TwoPane" $ TwoPane (3/100) (1/2)
--      im = (named "IM" $ resizeHorizontal 960 $ withIM (1%5) (Role "contact_list") (Grid)) ||| full ||| twoPane

myLayouts = layoutHook gnomeConfig

myManageHook  = composeOne [ className =? "Pidgin"      -?> doF (W.shift wsIM)
                           , className =? "Evolution"   -?> doF (W.shift wsMail)
                           , className =? "Firefox"     -?> doF (W.shift wsInet)
                           , className =? "Chromium"     -?> doF (W.shift wsInet)
                           , className =? "Rhythmbox"   -?> doF (W.shift wsMusic)
                           , className =? "Knotes"      -?> doFloat
                           --, title =? "mkpass"      -?> doFloat
                           , isFullscreen               -?> doFullFloat
                           , resource =? "Do"           -?> doFloat
                           ]
