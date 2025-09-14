#include <abc>

/*
 Inserts a recon team to _knownPos to do _objective
*/

params ["_knownPos", "_objective"];
// comment before semicolon

private _posTarget = _knownPos;
/*
comm
*/

private _close = nil;
EGVAR(ace,enabled);
private _dist = 2000;
private _closest = "";
private _abandoned = server getVariable ["NATOabandoned", []];
switch (abc) do {
    case 1: { 2 };
    default { 4 };
};
{
    _pos = _x select 0;
    _name = _x select 1;
    if (([_pos, _knownPos] call OT_fnc_regionIsConnected) /*&& !(_name in _abandoned)*/ ) then {
        _d = (_pos distance _knownPos);
        if (_d < _dist) then {
            _dist = _d;
            #define indented multiline \
define \
            macro
            _close = _pos;
            _closest = _name;
        };
    };
} forEach (OT_NATOobjectives);
_isAir = false;
if (isNil "_close") then {
    _isAir = true;
    {
        /*wrongly indented
        comment*/
        _x params ["_obpos", "_name", "_pri"];
        if !(_name in _abandoned) exitWith {
            _close = _obpos;
        };
    } forEach (OT_airportData call BIS_fnc_arrayShuffle);
};
// Group may not be moved into a vehicle, so it also needs space to spawn
_start = [_close, -50, 200, 1, 0, 0, 0] call BIS_fnc_findSafePos;
_group = [_start, west, OT_NATO_Group_Recon] call BIS_fnc_spawnGroup;

// These are special forces, they are much better than regular guys
// Randomskill macro to add some variance to units
#define RANDOMSKILL (random [0.75, 0.8, 0.85])
{
    #include <abc>
    /*
        Inserts a recon team to _knownPos to do _objective
    */

    _x setSkill ["courage", RANDOMSKILL];
    _x setSkill ["spotDistance", RANDOMSKILL];
} forEach (units _group);
_group allowFleeing 0.33; // Make them less likely to flee

// comment

#define ANOTHER macro

sleep 0.5;

_dir = (_close getDir _posTarget);

if (_isAir) then {

    //Determine direction to attack from (preferrably away from water)
    _attackdir = random 360;
    if (surfaceIsWater (_posTarget getPos [150, _attackDir])) then {
        _attackdir = _attackdir + 180;
        if (_attackdir > 359) then { _attackdir = _attackdir - 359 };
        if (surfaceIsWater (_posTarget getPos [150, _attackDir])) then {
            _attackdir = _attackdir + 90;
        };
    };
    _attackdir = _attackdir - 45;
    _ao = _posTarget getPos [(350 + random 150), (_attackdir + random 90)];
    _tgroup = createGroup blufor;

    _spawnpos = _close findEmptyPosition [15, 100, OT_NATO_Vehicle_AirTransport_Small];
    if (count _spawnpos == 0) then {
        _spawnpos = _close findEmptyPosition [
            8,
            100,
            OT_NATO_Vehicle_AirTransport_Small
        ];
    };
    _veh = OT_NATO_Vehicle_AirTransport_Small createVehicle _spawnpos;
    // middle comment
    _veh setDir _dir;
    _tgroup addVehicle _veh;

    [
        #define macro abc
    ];

    createVehicleCrew _veh;
    {
        _x moveInCargo _veh;
        _x setVariable ["garrison", "HQ", false];
    } forEach (units _group);

    sleep 2;

    _wp = _tgroup addWaypoint [_moveto, 0];
    _wp setWaypointType "SCRIPTED";
    _wp setWaypointStatements ["true", "[vehicle this] call OT_fnc_cleanup"];

    {
        _x addCuratorEditableObjects [units _tgroup, true];
    } forEach allCurators;
};
{
    _x addCuratorEditableObjects [units _group, true];
} forEach allCurators;
call {};
call { a = 1 };
call {
    a = 1;
    b = 2;
};
call { /*comm*/ a = 1 };
call {
    /*comm*/
    a = 1; /*comm*/
    b = 2;
};
call {
    a = 1;
};
call {
    a = 1;
    b = 2;
};
call {
    /*comm*/
    a = 1;
};
call {
    /*comm*/
    a = 1; /*comm*/
    b = 2;
};
sleep 2;

[1, 2, 3, 4, 5, 6, 7];
[
    1,
    2,
    3,
    4,
    5,
    6,
    7
];
[ /*comm*/ 1, 2, 3, 4, 5, 6, 7];
[
    /*comm*/
    1,
    2,
    3,
    4,
    5,
    6,
    7
];
[
    /*comm*/
    1,
    2,
    3,
    4,
    5,
    6,
    7
];
[
    1,
    2, /*comm*/
    [3, 4, 5],
    6,
    7
];
[
    1,
    2,
    [3, [4], 5],
    6,
    7
];
[
    1,
    2,
    [
        3,
        [
            4
        ],
        5
    ],
    6,
    7
];
[1];
[
    1
];
[];
[];

[
    /*comm*/

    1,
    2
];
[
    /*comm*/

    1
];
call {
    /*comm*/
    a = 1;
};
call { a = 1 };
{
    a = 1; /*comm*/
    b = 2;
};
{
    {
        sleep 2;
        sleep 1;
    };
};
{
    {
        {
            {
                sleep 2;
                sleep 1;
            };
        };
        {
            {
                sleep 2;
                sleep 1;
            };
        };
    };
};
{ [1, 2] };
{
    [
        1,
        2
    ];
};
[
    {
        a = 1;
        b = 2;
    }
];
{
    {
        a = 1
        b = 2;
    };
};
{
    {
        {
            a = 1
            b = 2;
        };
    };
};
if (a || b) then {
    if (c && d) then {};
};
if (a
    || b
) then {
    if (c
        && d
    ) then {};
};
if (a
    || b
    || c
) then {
    if (d
        && e
        && f
    ) then {};
};
if (a
    || b
    || c
) then {
    if (d
        && e
        && f
    ) then {};
};
if (true == a || b || c) then {
    if (true == d && e && f) then {};
};
if (true == a
    || b
    || c
) then {
    if (true == d
        && e
        && f
    ) then {};
};
if (true == a
    || b
    || c
) then {
    if (true == d
        && e
        && f
    ) then {};
};
if (true == (a || b || c)) then {
    if (true == (d
        && e
        && f
    )) then {};
};
if (call {
    a;
    b;
}
    || {
        c;
        d;
    }
    || [
        true,
        false
    ] select 0
) then {};

a = b
    && c;
b
    && c;
(b
    && c
);
(b
    && c
);
(b && c);
[
    b
        && c
];
[
    b && c,
    b && c
];
[
    b && c,
    b
        && c
];
[
    b
        && c,
    b && c
];
[
    b
        && c,
    b && c,
    b
        && c
];
x
    || b
        && c;
x
    && b
    || c;
a || (b || c);
a select (b || c);
a || (b || (c || (d || e)));
a
    || (b
        || (c
            || (d
                || e
            )
        )
    );
a
    || (b
        || (c
            && (d
                || e
            )
        )
    );
a
    || (b select (c || d));
a select (b
    || c
);

#define macro abc
