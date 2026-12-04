#if !macro
import cpp.CppAPI;

import external.Transparency;
import external.Wallpaper;
import external.WindowsData;

#if desktop
import funkin.api.DiscordClient;
#end

import funkin.backend.math.Vector3;

import funkin.backend.Conductor;
import funkin.backend.MusicBeatState;
import funkin.backend.MusicBeatSubstate;

import funkin.data.ClientPrefs;
import funkin.data.Highscore;
import funkin.data.Section;
import funkin.data.Song;
import funkin.data.StageData;
import funkin.data.WarpData;
import funkin.data.WeekData;

import funkin.game.shaders.AngelShader;
import funkin.game.shaders.BlendModeEffect;
import funkin.game.shaders.BloomShader;
import funkin.game.shaders.BrightnessContrastShader;
import funkin.game.shaders.CamDupeShader;
import funkin.game.shaders.ColorSwap;
import funkin.game.shaders.CRTShader;
import funkin.game.shaders.GrayScale;
import funkin.game.shaders.OldTVShader;
import funkin.game.shaders.OverlayShader;
import funkin.game.shaders.RippleShader;
import funkin.game.shaders.SilhouetteShader;
import funkin.game.shaders.SMWPixelBlurShader;
import funkin.game.shaders.TitleScreenShaders;
import funkin.game.shaders.VCRBorder;
import funkin.game.shaders.VCRMario85;
import funkin.game.shaders.WiggleEffect;
import funkin.game.shaders.YCBUEndingShader;

import funkin.objects.note.Note;
import funkin.objects.note.NoteSplash;
import funkin.objects.note.StrumNote;

import funkin.objects.Alphabet;
import funkin.objects.AttachedSprite;
import funkin.objects.AttachedText;
import funkin.objects.BGSprite;
import funkin.objects.Boyfriend;
import funkin.objects.Character;
import funkin.objects.CheckboxThingie;
import funkin.objects.FlxUIDropDownMenuCustom;
import funkin.objects.HealthIcon;
import funkin.objects.MenuCharacter;
import funkin.objects.MenuItem;
import funkin.objects.PaletteSprite;

import funkin.states.editors.CharacterEditorState;
import funkin.states.editors.ChartingState;
import funkin.states.editors.EditorLua;
import funkin.states.editors.EditorPlayState;
import funkin.states.editors.MasterEditorMenu;

import funkin.states.options.OptionsState;

import funkin.states.substates.CustomFreeplayState;
import funkin.states.substates.GameOverSubstate;
import funkin.states.substates.PauseSubState;
import funkin.states.substates.ResetScoreSubState;

import funkin.states.transitions.CustomFadeTransition;

import funkin.states.BotplayState;
import funkin.states.CreditsState;
import funkin.states.FlashingState;
import funkin.states.LoadingState;
import funkin.states.MainMenuState;
import funkin.states.PartyState;
import funkin.states.PatchNotes;
import funkin.states.PlayState;
import funkin.states.StoryMenuState;
import funkin.states.TitleState;
import funkin.states.WarpState;

import funkin.utils.CoolUtil;

import funkin.video.DSVideo;
import funkin.video.FlxVideo;

import funkin.Paths;
#end