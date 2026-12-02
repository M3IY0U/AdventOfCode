namespace AdventOfCode2024.Days._12;

public class Day12 : ADay
{
    private readonly char[][] _grid;
    private readonly int _width;
    private readonly int _height;

    private readonly (int x, int y)[]
        _directions = [(-1, 0), (1, 0), (0, -1), (0, 1)]; // Up, Down, Left, Right


    protected override Part Execute => Part.Two;


    public Day12()
    {
        var temp = Input.Select(line =>
            line.ToCharArray().ToArray()).ToArray();

        _grid = temp[0]
            .Select((_, colIndex) => temp.Select(row => row[colIndex]).ToArray())
            .ToArray();

        _width = _grid.Length;
        _height = _grid[0].Length;
    }

    protected override string Part1()
    {
        var d = new List<(char, HashSet<(int x, int y)>)>();

        for (var i = 0; i < _width; i++)
        {
            for (var j = 0; j < _height; j++)
            {
                var current = _grid[i][j];
                var area = FloodFill(i, j, current);
                if (area.Count > 0) d.Add((current, area));
            }
        }

        var uniqueAreas = d.DistinctBy(x => x.Item2, new Comparer()).ToList();

        var dings = uniqueAreas.Select(area => area.Item2.Count * CalculatePerimeter(area.Item2));

        return dings.Sum().ToString();
    }


    protected override string Part2()
    {
        Test.Main();
        return "";
        
        var d = new List<(char, HashSet<(int x, int y)>)>();

        for (var i = 0; i < _width; i++)
        {
            for (var j = 0; j < _height; j++)
            {
                var current = _grid[i][j];
                var area = FloodFill(i, j, current);
                if (area.Count > 0) d.Add((current, area));
            }
        }

        var uniqueAreas = d.DistinctBy(x => x.Item2, new Comparer()).ToList();

        
        return ""; //dings.Sum().ToString();
    }


    private int CalculatePerimeter(HashSet<(int x, int y)> area)
    {
        var perimeter = 0;

        if (area.Count == 1)
            return 4;

        foreach (var plant in area)
        foreach (var (dX, dY) in _directions)
            if (!area.Contains((plant.x + dX, plant.y + dY)))
                perimeter++;

        return perimeter;
    }

    private HashSet<(int x, int y)> FloodFill(int x, int y, char character)
    {
        if (_grid[x][y] != character)
            return [];

        var area = new HashSet<(int x, int y)>();
        var visited = new HashSet<(int x, int y)>();
        var stack = new Stack<(int x, int y)>();

        stack.Push((x, y));

        while (stack.Count > 0)
        {
            var (cX, cY) = stack.Pop();

            if (!IsWithinBounds(cX, cY, _width, _height) ||
                !visited.Add((cX, cY)) ||
                _grid[cX][cY] != character)
                continue;

            area.Add((cX, cY));

            foreach (var (dX, dY) in _directions)
            {
                stack.Push((cX + dX, cY + dY));
            }
        }

        return area;
    }

    private class Comparer : IEqualityComparer<HashSet<(int x, int y)>>
    {
        public bool Equals(HashSet<(int x, int y)>? x, HashSet<(int x, int y)>? y) =>
            x != null && y != null && x.SetEquals(y);

        public int GetHashCode(HashSet<(int x, int y)> obj) => 0;
    }
}