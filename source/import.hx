#if !macro
import flixel.video.FlxVideo;

import cpp.CppAPI;

import funkin.api.DiscordClient;

import funkin.backend.Conductor;
import funkin.backend.MusicBeatState;
import funkin.backend.MusicBeatSubstate;

import funkin.data.ClientPrefs;
import funkin.data.Highscore;
import funkin.data.Song;
import funkin.data.StageData;
import funkin.data.WeekData;

import funkin.game.shaders.BloomShader;
import funkin.game.shaders.ColorSwap;
import funkin.game.shaders.SMWPixelBlurShader;
import funkin.game.shaders.TitleScreenShaders;

import funkin.objects.note.Note;
import funkin.objects.note.NoteSplash;
import funkin.objects.note.StrumNote;

import funkin.objects.Alphabet;
import funkin.objects.AttachedSprite;
import funkin.objects.AttachedText;
import funkin.objects.BGSprite;
import funkin.objects.Boyfriend;
import funkin.objects.Character;
import funkin.objects.HealthIcon;

import funkin.states.transitions.CustomFadeTransition;

import funkin.utils.CoolUtil;

import funkin.Paths;
#end